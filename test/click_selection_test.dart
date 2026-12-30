import 'package:built_collection/built_collection.dart';
import 'package:scadnano_reducers/src/reducers/app_state_reducer.dart';
import 'package:scadnano_state_actions/src/actions/actions.dart' as actions;
import 'package:scadnano_state_actions/src/state/address.dart';
import 'package:scadnano_state_actions/src/state/app_state.dart';
import 'package:scadnano_state_actions/src/state/design.dart';
import 'package:scadnano_state_actions/src/state/grid.dart';
import 'package:scadnano_state_actions/src/state/helix.dart';
import 'package:scadnano_state_actions/src/state/select_mode.dart';
import 'package:test/test.dart';

import 'utils.dart';

/// Tests for issue #1214. Pressing the mouse on a strand or domain always starts a move, so the view uses
/// [AppUIState.selection_is_moving] on mouse up to tell a click from a drag.
main() {
  group('SelectionIsMoving', () {
    Address addr(int offset) => Address(helix_idx: 0, offset: offset, forward: true);
    var view_order_inverse = {0: 0}.build();
    late Design design;
    late AppState state;

    setUp(() {
      design = Design(
        helices: [Helix(idx: 0, max_offset: 40, grid: Grid.square)],
        grid: Grid.square,
      ).draw_strand(0, 0).move(8).commit();
      state = app_state_from_design(design);
    });

    test('nothing_pressed', () {
      expect(state.ui_state.selection_is_moving, false);
    });

    test('strand', () {
      state = app_state_reducer(state, actions.Select(design.strands[0], toggle: false));
      var start = actions.StrandsMoveStartSelectedStrands(
        address: addr(3),
        copy: false,
        original_helices_view_order_inverse: view_order_inverse,
      );
      state = app_state_reducer(state, start);
      expect(state.ui_state.strands_move, isNotNull);
      expect(state.ui_state.selection_is_moving, false);

      state = app_state_reducer(state, actions.StrandsMoveAdjustAddress(address: addr(5)));
      expect(state.ui_state.selection_is_moving, true);

      state = app_state_reducer(state, actions.StrandsMoveStop());
      expect(state.ui_state.selection_is_moving, false);
    });

    test('strand_copy_counts_as_moving_even_at_original_address', () {
      state = app_state_reducer(state, actions.Select(design.strands[0], toggle: false));
      var start = actions.StrandsMoveStartSelectedStrands(
        address: addr(3),
        copy: true,
        original_helices_view_order_inverse: view_order_inverse,
      );
      state = app_state_reducer(state, start);
      expect(state.ui_state.selection_is_moving, true);
    });

    test('domain', () {
      state = app_state_reducer(state, actions.SelectModesSet([SelectModeChoice.domain, SelectModeChoice.staple]));
      state = app_state_reducer(state, actions.Select(design.strands[0].domains[0], toggle: false));
      var start = actions.DomainsMoveStartSelectedDomains(
        address: addr(3),
        original_helices_view_order_inverse: view_order_inverse,
      );
      state = app_state_reducer(state, start);
      expect(state.ui_state.domains_move, isNotNull);
      expect(state.ui_state.selection_is_moving, false);

      state = app_state_reducer(state, actions.DomainsMoveAdjustAddress(address: addr(5)));
      expect(state.ui_state.selection_is_moving, true);
    });
  });
}
