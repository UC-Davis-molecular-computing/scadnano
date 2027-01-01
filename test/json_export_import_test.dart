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

  // issues #1301, #1302, #1303
  group('illegal_strands_in_files', () {
    const domain = {'helix': 0, 'forward': true, 'start': 0, 'end': 8};
    const mod_5p = {'display_text': 'B', 'vendor_code': '/5Biosg/', 'location': "5'"};
    const mod_3p = {'display_text': 'B', 'vendor_code': '/3Bio/', 'location': "3'"};
    const mod_int = {'display_text': 'B', 'vendor_code': '/iBiodT/', 'location': 'internal'};
    const mods_in_design = {
      'modifications_5p_in_design': {'/5Biosg/': mod_5p},
      'modifications_3p_in_design': {'/3Bio/': mod_3p},
      'modifications_int_in_design': {'/iBiodT/': mod_int},
    };

    Strand read(Map<String, dynamic> strand, [Map<String, dynamic> design_fields = const {}]) {
      // encode and decode, so that types are as when reading a file
      var json_str = jsonEncode({
        'version': '1.0.0',
        'grid': 'square',
        'helices': [
          {
            'max_offset': 32,
            'grid_position': [0, 0],
          },
        ],
        ...design_fields,
        'strands': [
          {
            'color': '#f74308',
            'domains': [domain],
            ...strand,
          },
        ],
      });
      return Design.from_json_str(json_str)!.strands[0];
    }

    Matcher throws_with(String text) =>
        throwsA(isA<IllegalDesignError>().having((error) => error.cause, 'cause', contains(text)));

    test('domain_length', () {
      Map<String, dynamic> strand(int start, int end) => {
        'domains': [
          {...domain, 'start': start, 'end': end},
        ],
      };
      expect(() => read(strand(8, 8)), throws_with('start offset 8'));
      expect(() => read(strand(9, 8)), throws_with('start offset 9'));
      expect(read(strand(7, 8)).dna_length, 1);
    });

    test('extension_on_circular_strand', () {
      const extension = {'extension_num_bases': 4};
      for (var domains in [
        [extension, domain],
        [domain, extension],
      ]) {
        expect(read({'domains': domains}).dna_length, 12);
        expect(() => read({'circular': true, 'domains': domains}), throws_with('circular'));
      }
      expect(read({'circular': true}).circular, true);
    });

    test('extension_of_negative_length', () {
      for (var domains in [
        [
          {'extension_num_bases': -3},
          domain,
        ],
        [
          domain,
          {'extension_num_bases': -3},
        ],
      ]) {
        expect(() => read({'domains': domains}), throws_with('negative'));
      }
    });

    test('index_of_internal_modification', () {
      for (var sequence in [
        {},
        {'sequence': 'AAAACCCC'},
      ]) {
        Map<String, dynamic> strand(int idx) => {
          ...sequence,
          'internal_modifications': {'$idx': '/iBiodT/'},
        };
        for (int idx in [0, 7]) {
          expect(read(strand(idx), mods_in_design).modifications_int.keys, [idx]);
        }
        for (int idx in [-1, 8, 20]) {
          expect(() => read(strand(idx), mods_in_design), throws_with('index $idx'));
        }
      }
    });

    test('modification_missing_from_design', () {
      const other = {'display_text': 'X', 'vendor_code': '/other/', 'location': "5'"};
      for (var (strand, code) in [
        ({'5prime_modification': '/5Biosg/'}, '/5Biosg/'),
        ({'3prime_modification': '/3Bio/'}, '/3Bio/'),
        (
          {
            'internal_modifications': {'3': '/iBiodT/'},
          },
          '/iBiodT/',
        ),
        ({'5prime_modification': 'B'}, 'B'), // shorter than the prefix that old files have
      ]) {
        for (var design_fields in [
          <String, dynamic>{},
          {
            'modifications_5p_in_design': {'/other/': other},
          },
          {
            'modifications_in_design': {'/other/': other},
          },
        ]) {
          expect(() => read(strand, design_fields), throws_with('modification $code of a strand not found'));
        }
      }
    });

    test('modifications_are_read', () {
      Map<String, dynamic> strand(String prefix_5p, String prefix_3p, String prefix_int) => {
        '5prime_modification': '$prefix_5p/5Biosg/',
        '3prime_modification': '$prefix_3p/3Bio/',
        'internal_modifications': {'3': '$prefix_int/iBiodT/'},
      };
      const all_mods = {
        'modifications_in_design': {'/5Biosg/': mod_5p, '/3Bio/': mod_3p, '/iBiodT/': mod_int},
      };
      for (var design_fields in [mods_in_design, all_mods]) {
        // old files have these prefixes
        for (var strand_json in [strand('', '', ''), strand("5'-", "3'-", 'internal-')]) {
          var read_strand = read(strand_json, design_fields);
          expect(read_strand.modification_5p!.vendor_code, '/5Biosg/');
          expect(read_strand.modification_3p!.vendor_code, '/3Bio/');
          expect(read_strand.modifications_int[3]!.vendor_code, '/iBiodT/');
        }
      }
    });
  });
}
