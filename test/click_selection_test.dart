import 'dart:math';

import 'package:built_collection/built_collection.dart';
import 'package:scadnano_reducers/src/reducers/app_state_reducer.dart';
import 'package:scadnano_state_actions/src/actions/actions.dart' as actions;
import 'package:scadnano_state_actions/src/state/address.dart';
import 'package:scadnano_state_actions/src/state/app_state.dart';
import 'package:scadnano_state_actions/src/state/design.dart';
import 'package:scadnano_state_actions/src/state/grid.dart';
import 'package:scadnano_state_actions/src/state/helix.dart';
import 'package:scadnano_state_actions/src/state/select_mode.dart';
import 'package:scadnano_view_middleware/src/view/selection_handler.dart';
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

  // issue #1234
  group('ClickDetector', () {
    late ClickDetector detector;
    setUp(() {
      detector = ClickDetector();
      detector.mouse_down(Point(100, 100));
    });

    test('click', () {
      detector.mouse_move(Point(102, 101)); // mouse can move a little during a click
      expect(detector.dragged, false);
    });

    test('drag', () {
      detector.mouse_move(Point(120, 100));
      expect(detector.dragged, true);
    });

    test('drag_away_and_back', () {
      detector.mouse_move(Point(120, 100));
      detector.mouse_move(Point(100, 100));
      expect(detector.dragged, true);
    });

    test('click_after_drag', () {
      detector.mouse_move(Point(120, 100));
      detector.mouse_down(Point(120, 100));
      expect(detector.dragged, false);
    });
  });
}
