import 'dart:math';

import 'package:built_collection/built_collection.dart';
import 'package:redux/redux.dart';
import 'package:scadnano_state_actions/src/state/app_state.dart';
import 'package:scadnano_state_actions/src/actions/actions.dart' as actions;
import 'package:scadnano_state_actions/src/constants.dart' as constants;
import 'package:scadnano_state_actions/src/state/domain.dart';
import 'package:scadnano_state_actions/src/state/modification.dart';
import 'package:scadnano_state_actions/src/state/strand.dart';

Strand insertion_deletion_reducer(Strand strand, actions.InsertionOrDeletionAction action) {
  Domain domain = action.domain;

  //XXX: we can't simply look for the domain using indexOf, which uses == to test for equality.
  // The reason is that if we are processing multiple deletions (or insertions),
  // and if there is a DNA sequence assigned, then processing the first deletion will shift
  // the DNA sequence forward or backward, making the Domains unequal. Instead we check for stuff that
  // could not have changed as a result of this batch processing: helix, direction, start, end.
  int dom_idx = 0;
  bool found = false;
  for (var ss in strand.substrands) {
    if (ss is Domain &&
        ss.helix == domain.helix &&
        ss.forward == domain.forward &&
        ss.start == domain.start &&
        ss.end == domain.end) {
      found = true;
      break;
    }
    dom_idx++;
  }
  if (!found) {
    print(
      'WARNING: could not find domain ${domain} on strand substrands: ${strand.substrands} '
      'when implementing action ${action}',
    );
    return strand;
  }

  // use the strand's current domain, not action.domain, which is stale if an earlier action in the same
  // batch already changed this domain
  Domain new_domain = insertion_deletion_domain_reducer(strand.substrands[dom_idx] as Domain, action);
  return replace_domain_keeping_bases(strand, dom_idx, new_domain);
}

/// Replaces the domain at index [substrand_idx] in [strand.substrands] by [new_domain], which should differ
/// from it only in its start, end, insertions, and deletions. Every base that is still there keeps its DNA and
/// its internal modification.
///
/// At an offset where the number of bases changes, the leftmost bases (on the helix, for both forward
/// and reverse domains) are kept. Bases after those are removed, or added as wildcards.
Strand replace_domain_keeping_bases(Strand strand, int substrand_idx, Domain new_domain) {
  Domain old_domain = strand.substrands[substrand_idx] as Domain;
  List<int?> old_idxs = _old_dna_idxs(old_domain, new_domain);

  String? old_seq = old_domain.dna_sequence;
  if (old_seq != null) {
    var new_seq = [
      for (int? idx in old_idxs) idx == null || idx >= old_seq.length ? constants.DNA_BASE_WILDCARD : old_seq[idx],
    ].join();
    new_domain = new_domain.set_dna_sequence(new_seq);
  }

  int domain_start_idx = 0;
  for (int i = 0; i < substrand_idx; i++) {
    domain_start_idx += strand.substrands[i].dna_length();
  }
  int domain_end_idx = domain_start_idx + old_domain.dna_length();
  int length_increase = new_domain.dna_length() - old_domain.dna_length();
  Map<int, ModificationInternal> new_mods = {};
  for (int idx in strand.modifications_int.keys) {
    int new_idx = idx;
    if (idx >= domain_end_idx) {
      new_idx = idx + length_increase;
    } else if (idx >= domain_start_idx) {
      int new_idx_in_domain = old_idxs.indexOf(idx - domain_start_idx);
      if (new_idx_in_domain < 0) {
        continue; // the modified base was removed
      }
      new_idx = domain_start_idx + new_idx_in_domain;
    }
    new_mods[new_idx] = strand.modifications_int[idx]!;
  }

  return strand.rebuild(
    (b) => b
      ..substrands[substrand_idx] = new_domain
      ..modifications_int.replace(new_mods),
  );
}

/// For each base of [new_domain], in 5' to 3' order, the index (also in 5' to 3' order) of the same base in
/// [old_domain], or null if it is a new base.
List<int?> _old_dna_idxs(Domain old_domain, Domain new_domain) {
  int start = min(old_domain.start, new_domain.start);
  int end = max(old_domain.end, new_domain.end);
  var old_num_bases = _num_bases_at_offsets(old_domain, start, end);
  var new_num_bases = _num_bases_at_offsets(new_domain, start, end);

  // indices in left to right order
  List<int?> old_idxs = [];
  int old_idx = 0;
  for (int i = 0; i < old_num_bases.length; i++) {
    for (int j = 0; j < new_num_bases[i]; j++) {
      old_idxs.add(j < old_num_bases[i] ? old_idx + j : null);
    }
    old_idx += old_num_bases[i];
  }

  if (!old_domain.forward) {
    int old_length = old_idx;
    old_idxs = [for (int? idx in old_idxs.reversed) idx == null ? null : old_length - 1 - idx];
  }
  return old_idxs;
}

/// Number of bases of [domain] at each offset from [start] (inclusive) to [end] (exclusive). Ignores insertions
/// and deletions outside of the domain, which existing designs can have because of issue #1180.
List<int> _num_bases_at_offsets(Domain domain, int start, int end) {
  var num_bases = [for (int offset = start; offset < end; offset++) domain.contains_offset(offset) ? 1 : 0];
  for (int deletion in domain.deletions) {
    if (domain.contains_offset(deletion)) {
      num_bases[deletion - start] -= 1;
    }
  }
  for (var insertion in domain.insertions) {
    if (domain.contains_offset(insertion.offset)) {
      num_bases[insertion.offset - start] += insertion.length;
    }
  }
  return num_bases;
}

Reducer<Domain> insertion_deletion_domain_reducer = combineReducers([
  TypedReducer<Domain, actions.InsertionAdd>(insertion_add_reducer),
  TypedReducer<Domain, actions.InsertionRemove>(insertion_remove_reducer),
  TypedReducer<Domain, actions.DeletionAdd>(deletion_add_reducer),
  TypedReducer<Domain, actions.DeletionRemove>(deletion_remove_reducer),
  TypedReducer<Domain, actions.InsertionLengthChange>(insertion_length_change_reducer),
]);

Domain insertion_add_reducer(Domain domain, actions.InsertionAdd action) {
  List<Insertion> insertions = domain.insertions.toList();
  List<int> insertion_offsets = [for (var insertion in insertions) insertion.offset];
  if (!insertion_offsets.contains(action.offset)) {
    insertions.add(Insertion(action.offset, 1));
    insertions.sort((i1, i2) => i1.offset - i2.offset);
  }
  return domain.rebuild((b) => b..insertions.replace(insertions));
}

Domain insertion_remove_reducer(Domain domain, actions.InsertionRemove action) {
  List<Insertion> insertions = domain.insertions.toList();
  insertions.remove(action.insertion);
  return domain.rebuild((b) => b..insertions.replace(insertions));
}

Domain deletion_add_reducer(Domain domain, actions.DeletionAdd action) {
  List<int> deletions = domain.deletions.toList();
  if (!deletions.contains(action.offset)) {
    deletions.add(action.offset);
    deletions.sort();
  }
  return domain.rebuild((b) => b..deletions.replace(deletions));
}

Domain deletion_remove_reducer(Domain domain, actions.DeletionRemove action) {
  List<int> deletions = domain.deletions.toList();
  deletions.remove(action.offset);
  return domain.rebuild((b) => b..deletions.replace(deletions));
}

Domain insertion_length_change_reducer(Domain domain, actions.InsertionLengthChange action) {
  List<Insertion> insertions = domain.insertions.toList();
  int idx = insertions.indexOf(action.insertion);
  Insertion changed_insertion = action.insertion.rebuild((i) => i..length = action.length);
  insertions[idx] = changed_insertion;
  return domain.rebuild((b) => b..insertions.replace(insertions));
}

BuiltList<Strand> insertions_length_change_reducer(
  BuiltList<Strand> strands,
  AppState state,
  actions.InsertionsLengthChange action,
) {
  assert(action.insertions.length == action.domains.length);

  Map<String, Map<Domain, List<Insertion>>> insertions_on_strand_id_domain = {};
  for (int i = 0; i < action.insertions.length; i++) {
    Insertion insertion = action.insertions[i];
    Domain domain = action.domains[i];

    String strand_id = domain.strand_id;
    if (!insertions_on_strand_id_domain.containsKey(strand_id)) {
      insertions_on_strand_id_domain[strand_id] = {};
    }

    Map<Domain, List<Insertion>> insertions_on_domain = insertions_on_strand_id_domain[strand_id]!;
    if (!insertions_on_domain.containsKey(domain)) {
      insertions_on_domain[domain] = [];
    }
    insertions_on_domain[domain]!.add(insertion);
  }

  var strands_builder = strands.toBuilder();
  for (String strand_id in insertions_on_strand_id_domain.keys) {
    Strand strand = state.design.strands_by_id[strand_id]!;
    int strand_idx = strands.indexOf(strand);

    var new_strand = strand;

    Map<Domain, List<Insertion>> insertions_on_domains = insertions_on_strand_id_domain[strand_id]!;
    for (Domain domain in insertions_on_domains.keys) {
      List<Insertion> insertions_to_change = insertions_on_domains[domain]!;
      List<Insertion> existing_insertions = domain.insertions.toList();
      for (Insertion insertion in insertions_to_change) {
        int idx = existing_insertions.indexOf(insertion);
        Insertion new_insertion = insertion.rebuild((b) => b..length = action.length);
        existing_insertions[idx] = new_insertion;
      }
      Domain new_domain = domain.rebuild((b) => b..insertions.replace(existing_insertions));
      int domain_idx = strand.substrands.indexOf(domain);
      new_strand = replace_domain_keeping_bases(new_strand, domain_idx, new_domain);
    }

    new_strand = new_strand.initialize();
    strands_builder[strand_idx] = new_strand;
  }

  return strands_builder.build();
}
