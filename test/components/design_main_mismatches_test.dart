@TestOn('browser')
import 'dart:html';

import 'package:built_collection/built_collection.dart';
import 'package:over_react_test/over_react_test.dart';
import 'package:scadnano_state_actions/src/state/design.dart';
import 'package:scadnano_state_actions/src/state/domain.dart';
import 'package:scadnano_state_actions/src/state/grid.dart';
import 'package:scadnano_state_actions/src/state/grid_position.dart';
import 'package:scadnano_state_actions/src/state/group.dart';
import 'package:scadnano_state_actions/src/state/helix.dart';
import 'package:scadnano_state_actions/src/state/position3d.dart';
import 'package:scadnano_view_middleware/src/view/design_main_dna_mismatches.dart';
import 'package:scadnano_view_middleware/src/view/design_main_unpaired_insertion_deletions.dart';
import 'package:test/test.dart';

import '../utils.dart' as utils;

/// Two helix groups, each with one helix at grid position (0, 0). The second
/// group is moved down so both helices are visible, but the y position of a
/// helix is group-local, so both helices have the same y position.
Design two_group_design() {
  var helices = [
    Helix(idx: 0, max_offset: 20, grid: Grid.square, grid_position: GridPosition(0, 0), group: 'first'),
    Helix(idx: 1, max_offset: 20, grid: Grid.square, grid_position: GridPosition(0, 0), group: 'second'),
  ];
  return Design(
    helices: helices,
    grid: Grid.square,
    groups: {
      'first': HelixGroup(helices_view_order: [0], grid: Grid.square),
      'second': HelixGroup(helices_view_order: [1], grid: Grid.square, position: Position3D(y: 20.0)),
    },
  );
}

void main() {
  utils.initializeComponentTests();

  test('mismatch stars are drawn on helices in different groups at the same position', () {
    var design = two_group_design();
    for (int h = 0; h < 2; h++) {
      design = design.draw_strand(h, 0).move(10).with_sequence('A' * 10).commit();
      design = design.draw_strand(h, 5).move(-5).with_sequence('TTCTT').commit();
    }

    var mismatched_helices = <int>{};
    for (var strand in design.strands) {
      for (var domain in strand.domains) {
        if (design.dna_mismatches_on_domain(domain).isNotEmpty) {
          mismatched_helices.add(domain.helix);
        }
      }
    }
    expect(mismatched_helices, {0, 1});

    var state = utils.app_state_from_design(design);
    var y_map = state.helix_idx_to_svg_position_map.map(
      (helix_idx, svg_position) => MapEntry(helix_idx, svg_position.y),
    );
    expect(y_map[0], y_map[1]);

    mount(
      (DesignMainDNAMismatches()
        ..design = design
        ..only_display_selected_helices = false
        ..side_selected_helix_idxs = BuiltSet<int>()
        ..helix_idx_to_svg_position_y_map = y_map)(),
      attachedToDocument: true,
    );

    expect(document.querySelectorAll('polygon.warning-star').length, 4);
  });

  test('unpaired insertion stars are drawn on helices in different groups at the same position', () {
    var design = two_group_design();
    for (int h = 0; h < 2; h++) {
      design = design.draw_strand(h, 0).move(10).with_insertions([Insertion(5, 1)]).commit();
      design = design.draw_strand(h, 10).move(-10).commit();
    }

    var unpaired_helices = <int>{};
    for (var strand in design.strands) {
      for (var domain in strand.domains) {
        if (design.unpaired_insertion_deletion_on_domain(domain).isNotEmpty) {
          unpaired_helices.add(domain.helix);
        }
      }
    }
    expect(unpaired_helices, {0, 1});

    var state = utils.app_state_from_design(design);
    var y_map = state.helix_idx_to_svg_position_map.map(
      (helix_idx, svg_position) => MapEntry(helix_idx, svg_position.y),
    );
    expect(y_map[0], y_map[1]);

    mount(
      (DesignMainUnpairedInsertionDeletions()
        ..design = design
        ..only_display_selected_helices = false
        ..side_selected_helix_idxs = BuiltSet<int>()
        ..helix_idx_to_svg_position_y_map = y_map)(),
      attachedToDocument: true,
    );

    expect(document.querySelectorAll('polygon.warning-star').length, 4);
  });
}
