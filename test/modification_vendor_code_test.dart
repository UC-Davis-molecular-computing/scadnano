import 'dart:convert';

import 'package:scadnano_reducers/src/reducers/app_state_reducer.dart';
import 'package:scadnano_state_actions/src/actions/actions.dart' as actions;
import 'package:scadnano_state_actions/src/constants.dart' as constants;
import 'package:scadnano_state_actions/src/json_serializable.dart';
import 'package:scadnano_state_actions/src/state/app_state.dart';
import 'package:scadnano_state_actions/src/state/design.dart';
import 'package:scadnano_state_actions/src/state/grid.dart';
import 'package:scadnano_state_actions/src/state/helix.dart';
import 'package:scadnano_state_actions/src/state/modification.dart';
import 'package:scadnano_state_actions/src/state/selectable.dart';
import 'package:scadnano_state_actions/src/state/strand.dart';
import 'package:test/test.dart';

import 'utils.dart';

/// Tests for issue #1198: modifications at the same location with the same vendor code are the same.
main() {
  Modification5Prime mod5(String text, {String code = '/5Biosg/'}) =>
      Modification5Prime(display_text: text, vendor_code: code);
  Modification3Prime mod3(String text, {String code = '/3Bio/'}) =>
      Modification3Prime(display_text: text, vendor_code: code);
  ModificationInternal mod_int(String text, {String code = '/iCy3/', int connector_length = 4}) =>
      ModificationInternal(display_text: text, vendor_code: code, connector_length: connector_length);

  // one strand on each helix, with given 5' modifications
  Design design_with_5p_mods(List<Modification5Prime?> mods) {
    var design = Design(
      helices: [for (int i = 0; i < mods.length + 1; i++) Helix(idx: i, max_offset: 20, grid: Grid.square)],
      grid: Grid.square,
    );
    for (int i = 0; i < mods.length; i++) {
      var maker = design.draw_strand(i, 0).move(8);
      design = (mods[i] == null ? maker : maker.with_modification_5p(mods[i]!)).commit();
    }
    return design;
  }

  List<String?> texts_5p(AppState state) => [for (var s in state.design.strands) s.modification_5p?.display_text];

  void expect_same_after_saving(AppState state) {
    var loaded = Design.from_json_str(json_encode(state.design))!;
    for (int i = 0; i < state.design.strands.length; i++) {
      expect(loaded.strands[i].modification_5p, state.design.strands[i].modification_5p);
      expect(loaded.strands[i].modification_3p, state.design.strands[i].modification_3p);
      expect(loaded.strands[i].modifications_int, state.design.strands[i].modifications_int);
    }
  }

  test('edit_one_modification_changes_others_with_same_vendor_code', () {
    var design = design_with_5p_mods([mod5('B'), mod5('B'), mod5('C', code: '/5Cy3/')]);
    var state = app_state_from_design(design);
    state = app_state_reducer(state, actions.ModificationEdit(strand: design.strands[1], modification: mod5('Bio')));
    expect(texts_5p(state), ['Bio', 'Bio', 'C']);
    expect_same_after_saving(state);

    // undone in one step
    state = app_state_reducer(state, actions.Undo(1));
    expect(texts_5p(state), ['B', 'B', 'C']);
  });

  test('edit_vendor_code_of_one_modification_leaves_others_with_old_vendor_code', () {
    var design = design_with_5p_mods([mod5('B'), mod5('B')]);
    var state = app_state_reducer(
      app_state_from_design(design),
      actions.ModificationEdit(
        strand: design.strands[1],
        modification: mod5('T', code: '/5BioTEG/'),
      ),
    );
    expect(texts_5p(state), ['B', 'T']);
    expect_same_after_saving(state);
  });

  test('add_modification_changes_others_with_same_vendor_code', () {
    var design = design_with_5p_mods([mod5('B'), null]);
    var state = app_state_reducer(
      app_state_from_design(design),
      actions.ModificationAdd(strand: design.strands[1], modification: mod5('Bio')),
    );
    expect(texts_5p(state), ['Bio', 'Bio']);
    expect_same_after_saving(state);
  });

  test('add_modification_to_several_strands_in_a_batch', () {
    // first strand's modification is replaced, so the ones after it are changed before their own action is applied
    var design = design_with_5p_mods([null, mod5('B'), mod5('B'), null, mod5('C', code: '/5Cy3/')]);
    var batch = actions.BatchAction([
      for (var i in [0, 1, 2, 3, 4]) actions.ModificationAdd(strand: design.strands[i], modification: mod5('Bio')),
    ], 'add modifications');
    var state = app_state_reducer(app_state_from_design(design), batch);
    expect(texts_5p(state), ['Bio', 'Bio', 'Bio', 'Bio', 'Bio']);
  });

  test('edit_selected_modifications_changes_unselected_with_same_vendor_code', () {
    var design = design_with_5p_mods([mod5('B'), mod5('B'), mod5('B')]);
    var selected = [
      for (var i in [1, 2])
        SelectableModification5Prime(modification: design.strands[i].modification_5p!, strand: design.strands[i]),
    ];
    var state = app_state_reducer(
      app_state_from_design(design),
      actions.Modifications5PrimeEdit(modifications: selected, new_modification: mod5('Bio')),
    );
    expect(texts_5p(state), ['Bio', 'Bio', 'Bio']);
  });

  test('3p_modifications_are_separate_from_5p', () {
    var design = Design(
      helices: [for (int i = 0; i < 2; i++) Helix(idx: i, max_offset: 20, grid: Grid.square)],
      grid: Grid.square,
    );
    for (int i = 0; i < 2; i++) {
      design = design
          .draw_strand(i, 0)
          .move(8)
          .with_modification_5p(mod5('5', code: '/X/'))
          .with_modification_3p(mod3('3', code: '/X/'))
          .commit();
    }
    var new_mod = mod3('new', code: '/X/');
    for (var action in [
      actions.ModificationEdit(strand: design.strands[0], modification: new_mod),
      actions.Modifications3PrimeEdit(
        modifications: [
          SelectableModification3Prime(modification: design.strands[0].modification_3p!, strand: design.strands[0]),
        ],
        new_modification: new_mod,
      ),
    ]) {
      var state = app_state_reducer(app_state_from_design(design), action);
      expect([for (var s in state.design.strands) s.modification_3p!.display_text], ['new', 'new']);
      expect(texts_5p(state), ['5', '5']);
      expect_same_after_saving(state);
    }
  });

  test('internal_modifications_on_same_and_other_strands', () {
    var design = Design(
      helices: [for (int i = 0; i < 2; i++) Helix(idx: i, max_offset: 20, grid: Grid.square)],
      grid: Grid.square,
    );
    var other = mod_int('D', code: '/iCy5/');
    for (int i = 0; i < 2; i++) {
      design = design
          .draw_strand(i, 0)
          .move(8)
          .with_modification_internal(1, mod_int('C'))
          .with_modification_internal(3, other)
          .with_modification_internal(5, mod_int('C'))
          .commit();
    }
    var new_mod = mod_int('Cy3', connector_length: 6);
    var strand = design.strands[0];
    for (var action in [
      actions.ModificationEdit(strand: strand, modification: new_mod, strand_dna_idx: 1),
      actions.ModificationAdd(strand: strand, modification: new_mod, strand_dna_idx: 1),
      actions.ModificationsInternalEdit(
        modifications: [
          SelectableModificationInternal(
            modification: strand.modifications_int[1]!,
            strand: strand,
            domain: strand.domains[0],
            dna_idx: 1,
          ),
        ],
        new_modification: new_mod,
      ),
    ]) {
      var state = app_state_reducer(app_state_from_design(design), action);
      for (var s in state.design.strands) {
        expect(s.modifications_int.toMap(), {1: new_mod, 3: other, 5: new_mod});
      }
      expect_same_after_saving(state);
    }
  });

  test('pasted_strands_use_modifications_of_design', () {
    var design = design_with_5p_mods([mod5('B')]);
    Strand copied = design_with_5p_mods([null, mod5('Bio')]).strands[1];
    Strand copied_other = copied.rebuild((b) => b..modification_5p.replace(mod5('T', code: '/5BioTEG/')));
    for (var (strand, text) in [(copied, 'B'), (copied_other, 'T')]) {
      var state = app_state_from_design(design);
      // same format as what is written to the system clipboard when copying strands
      var clipboard_content = json.encode({
        constants.strands_key: [strand.to_json_serializable()],
        constants.helices_view_order_key: [0, 1],
        constants.design_modifications_key: [
          {strand.modification_5p!.vendor_code: strand.modification_5p!.to_json_serializable()},
        ],
      });
      state = app_state_reducer(state, actions.ManualPasteInitiate(clipboard_content: clipboard_content));
      expect(state.ui_state.copy_info!.strands[0].modification_5p, strand.modification_5p);
      var strands_move = state.ui_state.copy_info!.create_strands_move(state, start_at_copied: true);
      state = app_state_reducer(state, actions.StrandsMoveCommit(strands_move: strands_move, autopaste: false));
      expect(texts_5p(state), ['B', text]);
      expect_same_after_saving(state);
    }
  });

  // used to fill in the dialog for adding a modification
  test('current_version_of_modification', () {
    var old = mod5('B');
    var design = design_with_5p_mods([old, null]);
    var state = app_state_reducer(
      app_state_from_design(design),
      actions.ModificationEdit(strand: design.strands[0], modification: mod5('Bio')),
    );
    expect(state.design.current_version_of_modification(old), mod5('Bio'));
    // not in design with this vendor code and type
    for (var mod in [mod5('T', code: '/5BioTEG/'), mod3('B', code: '/5Biosg/'), mod_int('B', code: '/5Biosg/')]) {
      expect(state.design.current_version_of_modification(mod), mod);
    }
  });
}
