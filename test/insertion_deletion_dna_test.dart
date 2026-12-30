import 'package:built_collection/built_collection.dart';
import 'package:scadnano_reducers/src/reducers/app_state_reducer.dart';
import 'package:scadnano_state_actions/src/actions/actions.dart' as actions;
import 'package:scadnano_state_actions/src/state/app_state.dart';
import 'package:scadnano_state_actions/src/state/design.dart';
import 'package:scadnano_state_actions/src/state/dna_ends_move.dart';
import 'package:scadnano_state_actions/src/state/domain.dart';
import 'package:scadnano_state_actions/src/state/grid.dart';
import 'package:scadnano_state_actions/src/state/helix.dart';
import 'package:scadnano_state_actions/src/state/modification.dart';
import 'package:scadnano_state_actions/src/state/select_mode.dart';
import 'package:scadnano_state_actions/src/state/selectable.dart';
import 'package:scadnano_state_actions/src/state/strand.dart';
import 'package:test/test.dart';

import 'utils.dart';

/// Tests for issue #1172: changing insertions/deletions should only change bases at their offset.
main() {
  Design empty_design() => Design(
    helices: [for (int i = 0; i < 2; i++) Helix(idx: i, max_offset: 40, grid: Grid.square)],
    grid: Grid.square,
  );

  // one strand from 0 to 8 on helix 0
  Design one_strand(String seq, {bool forward = true, List<int> deletions = const [], List<Insertion>? insertions}) {
    var maker = forward ? empty_design().draw_strand(0, 0).move(8) : empty_design().draw_strand(0, 8).move(-8);
    return maker.with_deletions(deletions).with_insertions(insertions ?? []).with_sequence(seq).commit();
  }

  Strand after(Design design, dynamic action) =>
      app_state_reducer(app_state_from_design(design), action).design.strands[0];

  Domain domain_of(Design design) => design.strands[0].domains[0];

  group('InsertionDeletionPreservesDNA', () {
    test('add_deletion', () {
      var design = one_strand('ACGTTGCA');
      var strand = after(design, actions.DeletionAdd(domain: domain_of(design), offset: 3, all_helices: false));
      expect(strand.dna_sequence, 'ACGTGCA');
    });

    test('remove_deletion', () {
      var design = one_strand('ACGTGCA', deletions: [3]);
      var strand = after(design, actions.DeletionRemove(domain: domain_of(design), offset: 3));
      expect(strand.dna_sequence, 'ACG?TGCA');
    });

    test('add_insertion', () {
      var design = one_strand('ACGTTGCA');
      var strand = after(design, actions.InsertionAdd(domain: domain_of(design), offset: 3, all_helices: false));
      expect(strand.dna_sequence, 'ACGT?TGCA');
    });

    test('remove_insertion', () {
      var design = one_strand('ACGTCCTGCA', insertions: [Insertion(3, 2)]);
      var strand = after(design, actions.InsertionRemove(domain: domain_of(design), insertion: Insertion(3, 2)));
      expect(strand.dna_sequence, 'ACGTTGCA');
    });

    for (var (length, expected) in [(1, 'ACGTCTGCA'), (3, 'ACGTCC?TGCA')]) {
      test('change_insertion_length_2_to_${length}', () {
        var design = one_strand('ACGTCCTGCA', insertions: [Insertion(3, 2)]);
        var domain = domain_of(design);
        var strand = after(
          design,
          actions.InsertionLengthChange(domain: domain, insertion: Insertion(3, 2), length: length),
        );
        expect(strand.dna_sequence, expected);

        strand = after(
          design,
          actions.InsertionsLengthChange(
            domains: [domain].build(),
            insertions: [Insertion(3, 2)].build(),
            length: length,
          ),
        );
        expect(strand.dna_sequence, expected);
      });
    }

    test('reverse_domain__first_base_is_leftmost', () {
      // offsets of bases, 5' to 3':  7 6 5 4 3 2 1 0
      var design = one_strand('ACGTTGCA', forward: false);
      var domain = domain_of(design);
      expect(after(design, actions.DeletionAdd(domain: domain, offset: 3, all_helices: false)).dna_sequence, 'ACGTGCA');
      // new base goes before the existing base in 5' to 3' order
      expect(
        after(design, actions.InsertionAdd(domain: domain, offset: 2, all_helices: false)).dna_sequence,
        'ACGTT?GCA',
      );

      // AACG TTT from issue: insertion of length 2 at offset 2 removed from both strands
      design = empty_design().draw_strand(0, 0).move(5).with_insertion(2, 2).with_sequence('AAACGTT').commit();
      design = design.draw_strand(0, 5).move(-5).with_insertion(2, 2).with_sequence('AACGTTT').commit();
      var state = app_state_from_design(design);
      for (int i = 0; i < 2; i++) {
        var domain = state.design.strands[i].domains[0];
        state = app_state_reducer(state, actions.InsertionRemove(domain: domain, insertion: Insertion(2, 2)));
      }
      expect(state.design.strands[0].dna_sequence, 'AAATT');
      expect(state.design.strands[1].dna_sequence, 'AATTT');
    });

    test('no_dna_stays_without_dna', () {
      var design = empty_design().draw_strand(0, 0).move(8).commit();
      var strand = after(design, actions.DeletionAdd(domain: domain_of(design), offset: 3, all_helices: false));
      expect(strand.dna_sequence, null);
    });

    // designs can have these because of issue #1180
    test('remove_insertion_outside_of_domain', () {
      var design = one_strand('ACGTTGCA');
      var domain = domain_of(design).rebuild(
        (b) => b
          ..insertions.replace([Insertion(9, 1)])
          ..dna_sequence = 'ACGTTGCA?',
      );
      design = design.rebuild(
        (b) => b..strands[0] = design.strands[0].rebuild((s) => s..substrands[0] = domain).initialize(),
      );
      var strand = after(design, actions.InsertionRemove(domain: domain_of(design), insertion: Insertion(9, 1)));
      expect(strand.domains[0].insertions, []);
      expect(strand.dna_sequence, 'ACGTTGCA');
    });

    test('several_deletions_on_one_domain_in_a_batch', () {
      var design = one_strand('ACGTTGCA');
      var domain = domain_of(design);
      var batch = actions.BatchAction([
        actions.DeletionAdd(domain: domain, offset: 2, all_helices: false),
        actions.DeletionAdd(domain: domain, offset: 5, all_helices: false),
      ], 'add deletions');
      var strand = after(design, batch);
      expect(strand.domains[0].deletions, [2, 5]);
      expect(strand.dna_sequence, 'ACTTCA');
    });

    test('delete_selected_insertions_and_deletions', () {
      var design = one_strand('ACGCCTGCA', deletions: [3], insertions: [Insertion(2, 2)]);
      var domain = domain_of(design);
      var state = app_state_from_design(design);
      state = app_state_reducer(
        state,
        actions.SelectModesSet([SelectModeChoice.deletion, SelectModeChoice.insertion, SelectModeChoice.staple]),
      );
      state = state.rebuild(
        (b) => b
          ..ui_state.selectables_store.selected_items.replace([
            SelectableDeletion(offset: 3, domain: domain, is_scaffold: false),
            SelectableInsertion(insertion: Insertion(2, 2), domain: domain, is_scaffold: false),
          ]),
      );
      state = app_state_reducer(state, actions.DeleteAllSelected());
      expect(state.design.strands[0].dna_sequence, 'ACG?TGCA');
    });

    test('internal_modifications_stay_on_their_bases', () {
      var mods = [
        for (var text in ['A', 'B', 'C', 'D']) ModificationInternal(display_text: text, vendor_code: '/i${text}/'),
      ];
      // B at offset 3, C at offset 5, D on the second domain
      var design = empty_design()
          .draw_strand(0, 0)
          .move(8)
          .cross(1)
          .move(-8)
          .with_sequence('ACGTTGCAACGTTGCA')
          .with_modification_internal(1, mods[0])
          .with_modification_internal(3, mods[1])
          .with_modification_internal(5, mods[2])
          .with_modification_internal(10, mods[3])
          .commit();
      var domain = domain_of(design);

      var strand = after(design, actions.DeletionAdd(domain: domain, offset: 3, all_helices: false));
      expect(strand.dna_sequence, 'ACGTGCAACGTTGCA');
      expect(strand.modifications_int.toMap(), {1: mods[0], 4: mods[2], 9: mods[3]});

      strand = after(design, actions.InsertionAdd(domain: domain, offset: 3, all_helices: false));
      expect(strand.modifications_int.toMap(), {1: mods[0], 3: mods[1], 6: mods[2], 11: mods[3]});
    });

    // also tests issue #1181: the extension means the reverse domain has different indices among the
    // substrands and among the domains of its strand
    test('moving_end_past_deletion_removes_it_from_bound_domain', () {
      var design = empty_design().draw_strand(0, 4).move(8).with_deletion(6).commit();
      design = design
          .draw_strand(0, 16)
          .extension_5p(2)
          .move(-16)
          .with_deletion(6)
          .with_sequence('GGAAAAAAAAACGTTTT')
          .commit();
      var move = DNAEndsMove(
        moves: [DNAEndMove(dna_end: domain_of(design).dnaend_5p, lowest_offset: 0, highest_offset: 11)].build(),
        original_offset: 4,
        current_offset: 8,
        helix: design.helices[0]!,
        geometry: design.geometry,
      );
      var state = app_state_reducer(app_state_from_design(design), actions.DNAEndsMoveCommit(dna_ends_move: move));
      expect(state.design.strands[0].domains[0].start, 8);
      expect(state.design.strands[0].domains[0].deletions, []);
      var bound = state.design.strands[1];
      expect(bound.domains[0].deletions, []);
      // offsets 15 to 7 are AAAAAAAAA, then the new base at offset 6
      expect(bound.dna_sequence, 'GGAAAAAAAAA?CGTTTT');
    });
  });

  group('MovingEndsPreservesDNA', () {
    // moves given ends (as pairs of strand index and whether it is the 5' end) by delta
    AppState move_ends(Design design, List<(int, bool)> ends, int delta) {
      var domains = [for (var (idx, _) in ends) design.strands[idx].domains[0]];
      return app_state_reducer(
        app_state_from_design(design),
        actions.DNAEndsMoveCommit(
          dna_ends_move: DNAEndsMove(
            moves: [
              for (int i = 0; i < ends.length; i++)
                DNAEndMove(
                  dna_end: ends[i].$2 ? domains[i].dnaend_5p : domains[i].dnaend_3p,
                  lowest_offset: 0,
                  highest_offset: 39,
                ),
            ].build(),
            original_offset: 20,
            current_offset: 20 + delta,
            helix: design.helices[0]!,
            geometry: design.geometry,
          ),
        ),
      );
    }

    var mods = [
      for (var text in ['A', 'B']) ModificationInternal(display_text: text, vendor_code: '/i${text}/'),
    ];

    // from offset 4 to 12 on helix 0, then to helix 1, with modifications at offset 7 and on second domain
    Design two_domains({required bool forward}) {
      var maker = forward
          ? empty_design().draw_strand(0, 4).move(8).cross(1).move(-8)
          : empty_design().draw_strand(0, 12).move(-8).cross(1).move(8);
      return maker
          .with_sequence('ACGTTGCAGGGGGGGG')
          .with_modification_internal(forward ? 3 : 4, mods[0])
          .with_modification_internal(10, mods[1])
          .commit();
    }

    for (var (forward, delta, seq, idxs) in [
      (true, -2, '??ACGTTGCAGGGGGGGG', [5, 12]),
      (true, 2, 'GTTGCAGGGGGGGG', [1, 8]),
      (false, 2, '??ACGTTGCAGGGGGGGG', [6, 12]),
      (false, -2, 'GTTGCAGGGGGGGG', [2, 8]),
    ]) {
      test('5p_end__forward_${forward}__delta_${delta}', () {
        var strand = move_ends(two_domains(forward: forward), [(0, true)], delta).design.strands[0];
        expect(strand.dna_sequence, seq);
        expect(strand.modifications_int.toMap(), {idxs[0]: mods[0], idxs[1]: mods[1]});
      });

      test('3p_end__forward_${forward}__delta_${delta}', () {
        var maker = forward ? empty_design().draw_strand(0, 4).move(8) : empty_design().draw_strand(0, 12).move(-8);
        var design = maker.with_sequence('ACGTTGCA').with_modification_internal(6, mods[0]).commit();
        var strand = move_ends(design, [(0, false)], -delta).design.strands[0];
        bool longer = seq.length > 16;
        expect(strand.dna_sequence, longer ? 'ACGTTGCA??' : 'ACGTTG');
        expect(strand.modifications_int.toMap(), longer ? {6: mods[0]} : {}); // removed with its base
      });
    }

    // issue #1233
    test('other_domain_with_insertion_outside_of_it_is_unchanged', () {
      var design = empty_design()
          .draw_strand(0, 0)
          .move(8)
          .cross(1)
          .move(-8)
          .with_sequence('ACGTACGTACGTACGT')
          .commit();
      var strand = design.strands[0];
      // designs saved before issue #1180 was fixed can have this
      var domain = strand.domains[1].rebuild((b) => b..insertions.replace([Insertion(20, 1)]));
      strand = strand.rebuild(
        (b) => b
          ..substrands[1] = domain.set_dna_sequence('ACGTACGTG')
          ..modifications_int.replace({16: mods[0]}),
      );
      design = design.rebuild((b) => b..strands[0] = strand.initialize());
      strand = move_ends(design, [(0, true)], 2).design.strands[0];
      expect(strand.dna_sequence, 'GTACGTACGTACGTG');
      expect(strand.modifications_int.toMap(), {14: mods[0]});
    });

    // issue #1180
    test('both_ends_move_right_past_insertion', () {
      var design = empty_design().draw_strand(0, 4).move(8).with_insertion(6, 1).with_sequence('ACGTACGTA').commit();
      design = design.draw_strand(0, 16).move(-16).with_insertion(6, 1).commit();
      var state = move_ends(design, [(0, true), (0, false)], 3);
      var domain = state.design.strands[0].domains[0];
      expect((domain.start, domain.end), (7, 15));
      expect(domain.insertions, []);
      expect(state.design.strands[1].domains[0].insertions, []);
      expect(state.design.strands[0].dna_sequence, 'ACGTA???');
    });

    test('both_ends_move_left_past_deletion', () {
      var design = empty_design().draw_strand(0, 4).move(8).with_deletion(10).commit();
      design = design.draw_strand(0, 20).move(-15).with_deletion(10).commit();
      var state = move_ends(design, [(0, true), (0, false)], -3);
      expect(state.design.strands[0].domains[0].deletions, []);
      expect(state.design.strands[1].domains[0].deletions, []);
    });

    test('5p_ends_of_bound_strands_move_together_past_insertion', () {
      var design = empty_design().draw_strand(0, 4).move(8).with_insertion(6, 1).commit();
      design = design
          .draw_strand(0, 16)
          .move(-16)
          .with_insertion(6, 1)
          .with_sequence('ACGTACGTACGTACGTA')
          .with_modification_internal(6, mods[0])
          .with_modification_internal(12, mods[1])
          .commit();
      var strand = move_ends(design, [(0, true), (1, true)], 3).design.strands[1];
      expect(strand.domains[0].insertions, []);
      expect(strand.dna_sequence, '???ACGTACGTAGTACGTA');
      expect(strand.modifications_int.toMap(), {9: mods[0], 14: mods[1]});
    });

    test('5p_and_3p_ends_of_bound_strands_move_together_past_deletion', () {
      var design = empty_design().draw_strand(0, 6).move(8).with_deletion(8).commit();
      design = design
          .draw_strand(0, 16)
          .move(-12)
          .with_deletion(8)
          .with_sequence('ACGTACGTACG')
          .with_modification_internal(8, mods[0]) // offset 6
          .commit();
      var strand = move_ends(design, [(0, true), (1, false)], 2).design.strands[1];
      expect(strand.domains[0].deletions, []);
      expect(strand.dna_sequence, 'ACGTACG?TA');
      expect(strand.modifications_int.toMap(), {9: mods[0]});
    });

    test('modification_not_lost_if_earlier_domain_of_bound_strand_also_moves', () {
      var design = empty_design().draw_strand(0, 4).move(8).with_insertion(6, 1).commit();
      // on helix 0, insertion is indices 17 and 18
      design = design
          .draw_strand(1, 0)
          .move(8)
          .cross(0, 16)
          .move(-14)
          .with_insertion(6, 1)
          .with_sequence('AAAAAAAACCCCCCCCCGTCCCC')
          .with_modification_internal(20, mods[0])
          .commit();
      var strand = move_ends(design, [(0, true), (1, false)], 3).design.strands[1];
      expect(strand.dna_sequence, 'AAAAAAAA???CCCCCCCCCTCCCC');
      expect(strand.modifications_int.toMap(), {22: mods[0]});
    });
  });
}
