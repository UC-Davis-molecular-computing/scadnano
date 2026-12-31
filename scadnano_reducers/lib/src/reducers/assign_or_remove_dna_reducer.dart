import 'package:built_collection/built_collection.dart';
import 'package:scadnano_state_actions/src/state/extension.dart';
import 'package:scadnano_state_actions/src/state/domain.dart';
import 'package:scadnano_state_actions/src/state/design.dart';
import 'package:scadnano_state_actions/src/state/loopout.dart';
import 'package:scadnano_state_actions/src/state/substrand.dart';

import 'package:scadnano_state_actions/src/state/strand.dart';
import 'package:scadnano_state_actions/src/state/app_state.dart';
import 'package:scadnano_state_actions/src/actions/actions.dart' as actions;
import 'package:scadnano_state_actions/src/util_state.dart' as util;
import 'package:scadnano_state_actions/src/constants.dart' as constants;

BuiltList<Strand> remove_dna_reducer(BuiltList<Strand> strands, actions.RemoveDNA action) {
  List<int> idxs = [];
  Strand strand = action.strand;

  if (action.remove_all) {
    idxs = [for (int idx = 0; idx < strands.length; idx++) idx];
  } else {
    int strand_idx = strands.indexOf(strand);
    idxs = [strand_idx];
    if (action.remove_complements) {
      // collect indices of strands bound to this one
      for (int i = 0; i < strands.length; i++) {
        Strand other_strand = strands[i];
        if (i != strand_idx && other_strand.overlaps(strand)) {
          idxs.add(i);
        }
      }
    }
  }

  List<Strand> strands_builder = strands.toList();
  for (int idx in idxs) {
    strands_builder[idx] = strands_builder[idx].remove_dna_sequence();
  }

  return strands_builder.toBuiltList();
}

/// Assigns to each strand in [action.strands] the complement of the strands bound to it.
///
/// If two of these strands are bound to each other, the bases of the one that comes first in the design are
/// kept, and only the other one becomes its complement (or vice versa where the first has a wildcard).
/// Otherwise each would get the complement of the other's old bases, which would only swap the mismatches.
BuiltList<Strand> assign_dna_reducer_complement_from_bound_strands(
  BuiltList<Strand> strands,
  AppState state,
  actions.AssignDNAComplementFromBoundStrands action,
) {
  List<Strand> all_strands = strands.toList();
  Map<Strand, int> strand_to_idx = {for (int i = 0; i < strands.length; i++) strands[i]: i};
  Set<Strand> selected_strands = action.strands.toSet();
  for (var strand_to_assign in action.strands) {
    int strand_to_assign_idx = strand_to_idx[strand_to_assign]!;
    bool strand_changed = false;
    for (var strand_with_dna in state.design.strands_overlapping[strand_to_assign]!) {
      if (strand_with_dna.dna_sequence != null) {
        bool bound_to_itself = strand_with_dna == strands[strand_to_assign_idx];
        String new_dna = bound_to_itself
            ? compute_dna_complement_from_itself(state.design, strand_to_assign)
            : compute_dna_complement_from(state.design, strand_to_assign, strand_with_dna, false);
        String? old_dna = strand_to_assign.dna_sequence;
        bool keep_bases =
            selected_strands.contains(strand_with_dna) && strand_to_assign_idx < strand_to_idx[strand_with_dna]!;
        if (keep_bases && old_dna != null) {
          new_dna = util.merge_wildcards_favor_first(old_dna, new_dna, constants.DNA_BASE_WILDCARD);
        }
        strand_to_assign = strand_to_assign.set_dna_sequence(new_dna);
        strand_changed = true;
      }
    }
    if (strand_changed) {
      all_strands[strand_to_assign_idx] = strand_to_assign;
    }
  }
  return all_strands.build();
}

BuiltList<Strand> assign_dna_reducer(BuiltList<Strand> strands, AppState state, actions.AssignDNA action) {
  Strand strand = action.strand;
  int strand_idx = strands.indexOf(strand); // need index before we start changing strand

  if (strand.dna_sequence != null) strand = strand.remove_dna_sequence();

  String seq = action.dna_sequence;
  seq = util.remove_whitespace_and_uppercase(seq);
  seq = util.pad_dna(seq, strand.dna_length);
  seq = merge_sequences_if_necessary(strand, seq);

  // first overwrite this strand in the builder list
  List<Strand> strands_builder = strands.toList();
  Strand strand_with_new_sequence = strand.set_dna_sequence(seq);
  strands_builder[strand_idx] = strand_with_new_sequence;

  // then assign to other strands if requested
  if (action.assign_complements) {
    for (int i = 0; i < strands_builder.length; i++) {
      Strand other_strand = strands_builder[i];
      if (i == strand_idx) {
        // The strand might bind to itself at some point and we want to allow a partial assignment to one
        // substrand to automatically assign the complement to the domain bound to it. But this only replaces
        // wildcards; the assigned bases are kept even if they are mismatches.
        if (seq.contains(constants.DNA_BASE_WILDCARD) && other_strand.overlaps(other_strand)) {
          String complement = compute_dna_complement_from(state.design, other_strand, other_strand, false);
          String new_dna = util.merge_wildcards_favor_first(seq, complement, constants.DNA_BASE_WILDCARD);
          strands_builder[i] = other_strand.set_dna_sequence(new_dna);
        }
        continue;
      }
      if (other_strand.overlaps(strand)) {
        String new_dna = compute_dna_complement_from(
          state.design,
          other_strand,
          strand_with_new_sequence,
          action.disable_change_sequence_bound_strand,
        );
        if (new_dna != other_strand.dna_sequence) {
          strands_builder[i] = other_strand.set_dna_sequence(new_dna);
        }
      }
    }
  }
  return strands_builder.toBuiltList();
}

// Lexicographically compare (start,end) overlap coordinates of o1 and o2.
int compare_overlap(((int, int), Domain) o1, ((int, int), Domain) o2) {
  var (o1_start, o1_end) = o1.$1; // (int, int)
  var (o2_start, o2_end) = o2.$1; // (int, int)

  if (o1_start != o2_start) {
    return o1_start - o2_start;
  } else {
    return o1_end - o2_end;
  }
}

/// Assuming a DNA sequence has been assigned to `strand_from`, assign its Watson-Crick
/// complement to the portions of `strand_to` that are bound to `other`.
///
/// Generally this is not called directly; use :py:meth:`DNADesign.assign_dna` to assign
/// a DNA sequence to a :any:`Strand`. The method :py:meth:`DNADesign.assign_dna` will calculate
/// which other :any:`Strand`'s need
/// to be assigned via :py:meth:`Strand.assign_dna_complement_from`.
///
/// However, it is permitted to assign the field :py:data:`Strand.dna_sequence` directly
/// via the method :py:meth:`Strand.set_dna_sequence`.
/// This is used, for instance, to assign a DNA sequence to a :any:`Strand` bound to another
/// :any:`Strand`
/// with an assigned DNA sequence where they overlap. In this case no error checking
/// about sequence complementarity is done. This can be used to intentionally assign *mismatching*
/// DNA sequences to :any:`Strand`'s that are bound on a :any:`Helix`.
///
/// If [only_substrand_idx] is given, only that substrand of [strand_to] is assigned.
String compute_dna_complement_from(
  Design design,
  Strand strand_to,
  Strand strand_from,
  bool error_on_change, {
  int? only_substrand_idx,
}) {
  assert(strand_from.dna_sequence != null);

  bool already_assigned = strand_to.dna_sequence != null;

  // put DNA sequences to assign to substrands in List, one position per substrand
  List<String> strand_complement_builder = [];
  if (already_assigned) {
    for (var substrand in strand_to.substrands) {
      strand_complement_builder.add(substrand.dna_sequence!);
    }
  } else {
    for (var substrand in strand_to.substrands) {
      String wildcards = constants.DNA_BASE_WILDCARD * substrand.dna_length();
      strand_complement_builder.add(wildcards);
    }
  }

  for (int ss_idx = 0; ss_idx < strand_to.substrands.length; ss_idx++) {
    if (only_substrand_idx != null && ss_idx != only_substrand_idx) {
      continue;
    }
    Substrand substrand_to = strand_to.substrands[ss_idx];
    String substrand_to_dna_sequence = "NO DNA SEQUENCE YET";
    if (substrand_to is Loopout || substrand_to is Extension) {
      substrand_to_dna_sequence = constants.DNA_BASE_WILDCARD * substrand_to.dna_length();
    } else if (substrand_to is Domain) {
      Domain domain_to = substrand_to;

      var unpaired_addresses = design.find_unpaired_insertion_deletions_on_domain(domain_to, true);
      if (unpaired_addresses.isNotEmpty) {
        var first_unpaired_address = unpaired_addresses.first;
        var err_msg =
            "I cannot assign DNA complements when there is an unpaired deletion or insertion, "
            "but I found one at this address:\n"
            "helix idx=${first_unpaired_address.helix_idx}, offset=${first_unpaired_address.offset}\n"
            "To view all of them in the design, go to View-->Show unpaired deletions/insertions.";
        throw ArgumentError(err_msg);
      }

      int helix_idx = domain_to.helix;
      List<Domain> domains_on_helix_from = strand_from.domains_on_helix[helix_idx]?.toList() ?? [];
      List<((int, int), Domain)> overlaps = [];
      for (var domain_from in domains_on_helix_from) {
        if (domain_to != domain_from && domain_to.overlaps(domain_from)) {
          (int, int) overlap = domain_to.compute_overlap(domain_from)!;
          overlaps.add((overlap, domain_from));
        }
      }
      overlaps.sort(compare_overlap);

      List<String> substrand_complement_builder = [];
      int start_idx = domain_to.start;
      // repeatedly insert wildcards into gaps, then reverse WC complement
      for (var overlap in overlaps) {
        var (overlap_left, overlap_right) = overlap.$1; // (int, int)
        Domain substrand_from = overlap.$2;
        // wildcards = DNA_base_wildcard * (overlap_left - start_idx)
        int num_wildcard_bases = domain_to.dna_length_in(start_idx, overlap_left - 1);
        String wildcards = constants.DNA_BASE_WILDCARD * num_wildcard_bases;

        String other_seq = substrand_from.dna_sequence_in(overlap_left, overlap_right - 1)!;
        String overlap_complement = util.wc(other_seq);
        substrand_complement_builder.add(wildcards);
        substrand_complement_builder.add(overlap_complement);
        start_idx = overlap_right;
      }
      // last wildcard for gap between last overlap and end
      // last_wildcards = DNA_base_wildcard * (substrand_to.end - start_idx)
      int last_num_wildcard_bases = domain_to.dna_length_in(start_idx, domain_to.end - 1);
      String last_wildcards = constants.DNA_BASE_WILDCARD * last_num_wildcard_bases;

      substrand_complement_builder.add(last_wildcards);

      // If pointing left, each individual overlap sequence was reverse orientation in wc(),
      // but not the list of all of them put together until now.
      if (!domain_to.forward) {
        substrand_complement_builder = substrand_complement_builder.reversed.toList();
      }

      substrand_to_dna_sequence = substrand_complement_builder.join('');
    }

    // merge with existing pre-assigned sequence
    String existing_substrand_to_dna_sequence = strand_complement_builder[ss_idx];
    var merge = error_on_change ? util.merge_wildcards : util.merge_wildcards_favor_first;
    String merged_substrand_to_dna_sequence = merge(
      substrand_to_dna_sequence,
      existing_substrand_to_dna_sequence,
      constants.DNA_BASE_WILDCARD,
    );
    strand_complement_builder[ss_idx] = merged_substrand_to_dna_sequence;
  }

  String strand_complement = strand_complement_builder.join('');
  String new_dna_sequence = strand_complement;
  if (strand_to.dna_sequence != null) {
    // previously we threw an error, but now we will default to the new sequence. The user should use
    // the option "warn if assigning different sequence to bound strand" when assigning DNA to avoid this
    // choice silently overwriting their DNA
    if (!error_on_change) {
      new_dna_sequence = util.merge_wildcards_favor_first(
        new_dna_sequence,
        strand_to.dna_sequence!,
        constants.DNA_BASE_WILDCARD,
      );
    } else {
      try {
        new_dna_sequence = util.merge_wildcards(strand_to.dna_sequence!, new_dna_sequence, constants.DNA_BASE_WILDCARD);
      } on ArgumentError {
        Domain dom_to = strand_to.first_domain;
        Domain dom_from = strand_from.first_domain;
        var msg =
            'strand starting at helix ${dom_to.helix}, offset ${dom_to.offset_5p} has '
            'length '
            '${strand_to.dna_length} and already has a partial DNA sequence assignment of length '
            '${strand_to.dna_sequence!.length}, which is \n'
            '${strand_to.dna_sequence}, '
            'but you tried to assign sequence of length ${new_dna_sequence.length} to it, which '
            'is\n${new_dna_sequence} (this assignment was indirect, since you assigned directly '
            'to a strand bound to this one). This occurred while directly assigning a DNA '
            'sequence to the strand whose 5\' end is at helix ${dom_from.helix}, and is of '
            'length ${strand_from.dna_length}.';
        throw IllegalDesignError(msg);
      }
    }
  }
  return new_dna_sequence;
}

/// Returns DNA sequence for [strand], which is bound to itself and has a DNA sequence, that removes mismatches
/// between its bound domains. Of two bases bound to each other, the one in the domain closer to the 5' end is
/// kept, and the other becomes its complement (or vice versa if the first is a wildcard).
String compute_dna_complement_from_itself(Design design, Strand strand) {
  for (int i = 0; i < strand.substrands.length; i++) {
    var domain = strand.substrands[i];
    if (domain is! Domain || !strand.domains.takeWhile((d) => d != domain).any((d) => d.overlaps(domain))) {
      continue; // not bound to an earlier domain
    }
    // hide the DNA of this and later domains, so that this domain is only complemented from earlier domains
    var earlier = strand.rebuild(
      (b) => b
        ..substrands.replace([
          for (int j = 0; j < strand.substrands.length; j++)
            j < i
                ? strand.substrands[j]
                : strand.substrands[j].set_dna_sequence(
                    constants.DNA_BASE_WILDCARD * strand.substrands[j].dna_length(),
                  ),
        ]),
    );
    String new_dna = compute_dna_complement_from(design, strand, earlier, false, only_substrand_idx: i);
    int start = strand.get_seq_start_idx(strand.substrands[i]);
    String new_dna_domain = new_dna.substring(start, start + strand.substrands[i].dna_length());
    strand = strand.rebuild((b) => b..substrands[i] = strand.substrands[i].set_dna_sequence(new_dna_domain));
  }
  // now fill in wildcards in earlier domains from later domains
  String complement = compute_dna_complement_from(design, strand, strand, false);
  return util.merge_wildcards_favor_first(strand.dna_sequence!, complement, constants.DNA_BASE_WILDCARD);
}

String merge_sequences_if_necessary(Strand strand, String seq) {
  if (strand.dna_sequence != null) {
    try {
      seq = util.merge_wildcards(seq, strand.dna_sequence!, constants.DNA_BASE_WILDCARD);
    } on ArgumentError {
      var first_ss = strand.first_domain;
      var msg =
          'strand starting at helix ${first_ss.helix}, offset ${first_ss.offset_5p} has '
          'length '
          '${strand.dna_length} and already has a DNA sequence assignment of length '
          '${strand.dna_sequence!.length}, which is \n'
          '${strand.dna_sequence}, '
          'but you tried to assign a different sequence of length ${seq.length} to '
          'it, which is\n{$seq}.';
      throw IllegalDesignError(msg);
    }
  }
  return seq;
}
