import 'dart:convert';

import 'package:scadnano_state_actions/src/state/grid_position.dart';
import 'package:color/color.dart';
import 'package:scadnano_state_actions/src/actions/actions.dart';
import 'package:scadnano_state_actions/src/json_serializable.dart';
import 'package:scadnano_reducers/src/reducers/app_state_reducer.dart';
import 'package:scadnano_reducers/src/reducers/assign_or_remove_dna_reducer.dart';
import 'package:scadnano_reducers/src/reducers/change_loopout_ext_properties.dart';
import 'package:scadnano_reducers/src/reducers/delete_reducer.dart';
import 'package:scadnano_reducers/src/reducers/nick_ligate_join_by_crossover_reducers.dart';
import 'package:scadnano_reducers/src/reducers/assign_domain_names_reducer.dart';
import 'package:scadnano_state_actions/src/state/app_state.dart';
import 'package:scadnano_state_actions/src/state/domain.dart';
import 'package:scadnano_state_actions/src/state/helix.dart';
import 'package:scadnano_state_actions/src/state/grid.dart';
import 'package:scadnano_state_actions/src/state/loopout.dart';
import 'package:scadnano_state_actions/src/state/select_mode.dart';
import 'package:scadnano_state_actions/src/state/strand.dart';
import 'package:scadnano_state_actions/src/state/dna_assign_options.dart';
import 'package:test/test.dart';

import 'package:scadnano_state_actions/src/state/design.dart';
import 'package:scadnano_state_actions/src/actions/actions.dart' as actions;

import 'utils.dart';

main() {
  group('JSON export/import', () {
    test('simple_design_domain_and_strand_colors', () {
      var helices = [for (int idx = 0; idx < 4; idx++) Helix(idx: idx, max_offset: 100, grid: Grid.square)];
      var design = Design(helices: helices, grid: Grid.square);

      var ext_5p_color = Color.rgb(0, 0, 0);
      var dom1_color = Color.rgb(1, 0, 0);
      var dom2_color = Color.rgb(2, 0, 0);
      var loop_color = Color.rgb(3, 0, 0);
      Color? dom3_color = null;
      var ext_3p_color = Color.rgb(4, 0, 0);
      var strand_color = Color.rgb(5, 0, 0);
      design = design
          .draw_strand(0, 0)
          .extension_5p(5)
          .with_domain_color(ext_5p_color)
          .move(8)
          .with_domain_color(dom1_color)
          .cross(1)
          .move(-8)
          .with_domain_color(dom2_color)
          .loopout(2, 5)
          .with_domain_color(loop_color)
          .move(8)
          .extension_3p(5)
          .with_domain_color(ext_3p_color)
          .with_color(strand_color)
          .commit();

      var design_json = design.to_json_serializable();
      // print(design_json);
      design = Design.from_json(design_json);
      expect(design.strands.length, 1);
      var strand = design.strands[0];
      expect(strand.substrands.length, 6);
      var ext_5p = strand.substrands[0];
      var dom1 = strand.substrands[1];
      var dom2 = strand.substrands[2];
      var loop = strand.substrands[3];
      var dom3 = strand.substrands[4];
      var ext_3p = strand.substrands[5];

      expect(ext_5p.color, ext_5p_color);
      expect(dom1.color, dom1_color);
      expect(dom2.color, dom2_color);
      expect(loop.color, loop_color);
      expect(dom3.color, dom3_color);
      expect(ext_3p.color, ext_3p_color);
      expect(strand.color, strand_color);
    });

    test('loopout_name', () {
      var helices = [for (int idx = 0; idx < 4; idx++) Helix(idx: idx, max_offset: 100, grid: Grid.square)];
      var design = Design(helices: helices, grid: Grid.square);

      design = design
          .draw_strand(0, 0)
          .move(8)
          .with_domain_name('dom1')
          .loopout(1, 5)
          .with_domain_name('loop')
          .with_domain_label('loop label')
          .move(-8)
          .with_domain_name('dom2')
          .commit();

      var design_json = design.to_json_serializable();
      // print(design_json);
      design = Design.from_json(design_json);
      expect(design.strands.length, 1);
      var strand = design.strands[0];
      expect(strand.substrands.length, 3);
      var dom1 = strand.substrands[0];
      var loop = strand.substrands[1];
      var dom2 = strand.substrands[2];

      expect(dom1.name, 'dom1');
      expect(loop.name, 'loop');
      expect(loop.label, 'loop label');
      expect(dom2.name, 'dom2');
    });
  });

  // issue #1291: before version 0.7.0, the default grid was square
  group('files_without_grid', () {
    Map<String, dynamic> json_map(String? version, {List<int>? grid_position = const [0, 1], String? grid}) => {
      if (version != null) 'version': version,
      if (grid != null) 'grid': grid,
      'helices': [
        {
          'max_offset': 16,
          if (grid_position != null) 'grid_position': grid_position else 'position': {'x': 0, 'y': 0, 'z': 0},
        },
      ],
      'strands': [
        {
          'color': '#f74308',
          'domains': [
            {'helix': 0, 'forward': true, 'start': 0, 'end': 8},
          ],
        },
      ],
    };

    test('grid_is_square_before_version_0_7_0', () {
      for (var version in ['0.0.1', '0.6.7']) {
        expect(Design.from_json(json_map(version)).grid, Grid.square);
      }
    });

    test('grid_is_none_since_version_0_7_0', () {
      for (var version in ['0.7.0', '0.19.4', '1.0.0', null]) {
        expect(() => Design.from_json(json_map(version)), throwsA(isA<IllegalDesignError>()));
        expect(Design.from_json(json_map(version, grid_position: null)).grid, Grid.none);
      }
    });

    test('grid_in_old_file_is_used', () {
      expect(Design.from_json(json_map('0.6.7', grid: 'honeycomb')).grid, Grid.honeycomb);
      expect(Design.from_json(json_map('0.6.7', grid_position: null)).grid, Grid.none);
    });

    test('third_number_in_grid_position_is_ignored', () {
      var helix = Design.from_json(json_map('0.9.0', grid: 'square', grid_position: [2, 3, 0])).helices[0]!;
      expect(helix.grid_position, GridPosition(2, 3));
    });
  });
}
