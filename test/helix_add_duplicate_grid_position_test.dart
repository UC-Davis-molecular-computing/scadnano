import 'package:scadnano_reducers/src/reducers/app_state_reducer.dart';
import 'package:scadnano_state_actions/src/actions/actions.dart';
import 'package:scadnano_state_actions/src/state/app_state.dart';
import 'package:scadnano_state_actions/src/state/app_ui_state.dart';
import 'package:scadnano_state_actions/src/state/design.dart';
import 'package:scadnano_state_actions/src/state/grid.dart';
import 'package:scadnano_state_actions/src/state/grid_position.dart';
import 'package:scadnano_state_actions/src/state/helix.dart';
import 'package:test/test.dart';

/// Same as test/utils.dart app_state_from_design, without the browser-only imports of utils.dart.
AppState state_from_design(Design design) {
  var ui_state = AppUIState.from_design(design);
  return (DEFAULT_AppState.toBuilder()
        ..maybe_design.replace(design)
        ..ui_state.replace(ui_state)
        ..error_message = '')
      .build();
}

Design one_helix_design() => Design(
  helices: [Helix(idx: 0, grid: Grid.square, grid_position: GridPosition(0, 0))],
  grid: Grid.square,
);

main() {
  group('helix_add_at_a_grid_position_already_taken', () {
    test('leaves_the_design_alone', () {
      var state = state_from_design(one_helix_design());

      var new_state = app_state_reducer(state, HelixAdd(grid_position: GridPosition(0, 0)));

      expect(new_state.design.helices.length, 1);
      expect(new_state.design.helices[0]!.grid_position, GridPosition(0, 0));
      expect(new_state.design.default_group().helices_view_order.toList(), [0]);
    });

    test('adds_a_helix_at_a_free_grid_position', () {
      var state = state_from_design(one_helix_design());

      var new_state = app_state_reducer(state, HelixAdd(grid_position: GridPosition(0, 1)));

      expect(new_state.design.helices.length, 2);
      expect(new_state.design.helices[1]!.grid_position, GridPosition(0, 1));
      expect(new_state.design.default_group().helices_view_order.toList(), [0, 1]);
    });
  });
}
