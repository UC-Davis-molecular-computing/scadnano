import 'dart:convert';

import 'package:scadnano_state_actions/src/constants.dart' as constants;
import 'package:scadnano_state_actions/src/state/helix.dart';
import 'package:color/color.dart';
import 'package:scadnano_state_actions/src/state/design.dart';
import 'package:scadnano_state_actions/src/state/domain.dart';
import 'package:scadnano_state_actions/src/state/grid.dart';
import 'package:scadnano_state_actions/src/state/grid_position.dart';
import 'package:scadnano_state_actions/src/state/strand.dart';
import 'package:scadnano_view_middleware/src/middleware/export_cadnano_file.dart';
import 'package:test/test.dart';

import 'utils.dart';
import 'package:scadnano_state_actions/src/util_state.dart' as util_state;

/// cadnano v2 design with two helices, and one strand that visits the given (helix, offset) pairs. [skips] are
/// pairs (helix, offset) and [loops] are triples (helix, offset, length)
Map<String, dynamic> cadnano_v2_design(
  String strand_type,
  List<(int, int)> path, {
  bool circular = false,
  List<(int, int)> skips = const [],
  List<(int, int, int)> loops = const [],
}) {
  int num_bases = 32;
  var vstrands = [
    for (int num = 0; num < 2; num++)
      <String, dynamic>{
        'num': num,
        'row': num,
        'col': 0,
        for (var key in ['scaf', 'stap'])
          key: [
            for (int i = 0; i < num_bases; i++) [-1, -1, -1, -1],
          ],
        for (var key in ['skip', 'loop']) key: List.filled(num_bases, 0),
        'stap_colors': [],
        'scafLoop': [],
        'stapLoop': [],
      },
  ];
  for (int i = 0; i < path.length; i++) {
    var (helix, offset) = path[i];
    if (i > 0 || circular) {
      var (from_helix, from_offset) = path[(i - 1) % path.length];
      vstrands[helix][strand_type][offset].setRange(0, 2, [from_helix, from_offset]);
    }
    if (i < path.length - 1 || circular) {
      var (to_helix, to_offset) = path[(i + 1) % path.length];
      vstrands[helix][strand_type][offset].setRange(2, 4, [to_helix, to_offset]);
    }
  }
  for (var (helix, offset) in skips) {
    vstrands[helix]['skip'][offset] = -1;
  }
  for (var (helix, offset, length) in loops) {
    vstrands[helix]['loop'][offset] = length;
  }
  return {'name': 'test', 'vstrands': vstrands};
}

main() {
  group('Import from cadnano v2 keeps insertions and deletions (issue #1246)', () {
    List<(int, int)> path_on_helix(int helix, int start, int end, {required bool forward}) => [
      for (int i = 0; i < end - start; i++) (helix, forward ? start + i : end - 1 - i),
    ];

    Domain domain(
      int helix,
      bool forward,
      int start,
      int end, {
      required bool is_scaffold,
      List<int> deletions = const [],
      List<Insertion> insertions = const [],
    }) => Domain(
      helix: helix,
      forward: forward,
      start: start,
      end: end,
      deletions: deletions,
      insertions: insertions,
      is_scaffold: is_scaffold,
    );

    check(Map<String, dynamic> json_dict, bool circular, List<Domain> expected_domains) {
      // check lists directly, since setting is_first and is_last in the strand changes the domains
      var strands = Design.from_cadnano_v2(json_dict).strands;
      expect(strands.length, 1);
      expect(strands[0].circular, circular);
      expect(
        strands[0].domains.map((d) => (d.helix, d.forward, d.start, d.end)),
        expected_domains.map((d) => (d.helix, d.forward, d.start, d.end)),
      );
      expect(strands[0].domains.map((d) => d.deletions), expected_domains.map((d) => d.deletions));
      expect(strands[0].domains.map((d) => d.insertions), expected_domains.map((d) => d.insertions));
    }

    test('at_both_ends_of_domains', () {
      var path = path_on_helix(0, 4, 12, forward: true) + path_on_helix(1, 4, 12, forward: false);
      check(cadnano_v2_design('scaf', path, skips: [(0, 4), (0, 11)], loops: [(1, 4, 2), (1, 11, 3)]), false, [
        domain(0, true, 4, 12, is_scaffold: true, deletions: [4, 11]),
        domain(1, false, 4, 12, is_scaffold: true, insertions: [Insertion(4, 2), Insertion(11, 3)]),
      ]);
    });

    test('in_circular_strands', () {
      var path = path_on_helix(0, 4, 12, forward: false) + path_on_helix(1, 4, 12, forward: true);
      check(
        cadnano_v2_design(
          'stap',
          path,
          circular: true,
          skips: [(0, 4), (0, 8), (1, 8)],
          loops: [(0, 6, 1), (0, 11, 2)],
        ),
        true,
        [
          domain(
            0,
            false,
            4,
            12,
            is_scaffold: false,
            deletions: [4, 8],
            insertions: [Insertion(6, 1), Insertion(11, 2)],
          ),
          domain(1, true, 4, 12, is_scaffold: false, deletions: [8]),
        ],
      );
    });

    for (bool forward in [true, false]) {
      var strand_type = forward ? 'scaf' : 'stap';

      test('circular_strand_on_one_helix__forward_${forward}', () {
        var path = path_on_helix(0, 4, 12, forward: forward);
        check(cadnano_v2_design(strand_type, path, circular: true, skips: [(0, 11)]), true, [
          domain(0, forward, 4, 12, is_scaffold: forward, deletions: [11]),
        ]);
      });

      test('circular_strand_with_nonadjacent_domains_on_one_helix__forward_${forward}', () {
        var path = path_on_helix(0, 4, 8, forward: forward) + path_on_helix(0, 12, 16, forward: forward);
        check(cadnano_v2_design(strand_type, path, circular: true), true, [
          domain(0, forward, 4, 8, is_scaffold: forward),
          domain(0, forward, 12, 16, is_scaffold: forward),
        ]);
      });
    }

    for (var filename in [
      'test_2_stape_2_helix_origami_deletions_insertions.json',
      'test_32_helix_rectangle.json',
      'test_Nature09_monolith.json',
      'test_Science09_prot120_98_v3.json',
      'test_circular_auto_staple.json',
      'test_circular_auto_staple_hex.json',
      'test_helices_order.json',
      'test_huge_hex.json',
      'test_paranemic_crossover.json',
    ]) {
      test('import_then_export_keeps_everything__${filename}', () async {
        var content = await util_state.get_text_file_content('../test/tests_inputs/cadnano_v2_import/${filename}');
        var expected = jsonDecode(content);
        var exported = to_cadnano_v2_serializable(Design.from_cadnano_v2(jsonDecode(content)));
        expect(exported['vstrands'].length, expected['vstrands'].length);
        for (int i = 0; i < expected['vstrands'].length; i++) {
          for (var key in ['num', 'row', 'col', 'scaf', 'stap', 'skip', 'loop']) {
            expect(jsonEncode(exported['vstrands'][i][key]), jsonEncode(expected['vstrands'][i][key]));
          }
        }
      });
    }
  });

  group('ImportCadnanoV2', () {
    test('test_32_helix_rectangle', () async {
      String filename = 'cadnano_v2_import/test_32_helix_rectangle.json';
      Design design = Design.from_cadnano_v2_json_str(
        await util_state.get_text_file_content('../test/tests_inputs/${filename}'),
      );
      expect(design.helices.length, 35);
    });

    test('test_helices_order', () async {
      String filename = 'cadnano_v2_import/test_helices_order.json';
      Design design = Design.from_cadnano_v2_json_str(
        await util_state.get_text_file_content('../test/tests_inputs/${filename}'),
      );
      expect(design.helices.length, 11);
    });

    test('test_huge_hex', () async {
      String filename = 'cadnano_v2_import/test_huge_hex.json';
      Design design = Design.from_cadnano_v2_json_str(
        await util_state.get_text_file_content('../test/tests_inputs/${filename}'),
      );
      expect(design.helices.length, 26);
    });
    test('test_Science09_prot120_98_v3', () async {
      String filename = 'cadnano_v2_import/test_Science09_prot120_98_v3.json';
      Design design = Design.from_cadnano_v2_json_str(
        await util_state.get_text_file_content('../test/tests_inputs/${filename}'),
      );
      expect(design.helices.length, 19);
    });
    test('test_Nature09_monolith', () async {
      String filename = 'cadnano_v2_import/test_Nature09_monolith.json';
      Design design = Design.from_cadnano_v2_json_str(
        await util_state.get_text_file_content('../test/tests_inputs/${filename}'),
      );
      expect(design.helices.length, 60);
    });
    test('test_circular_auto_staple', () async {
      String filename = 'cadnano_v2_import/test_circular_auto_staple.json';
      Design design = Design.from_cadnano_v2_json_str(
        await util_state.get_text_file_content('../test/tests_inputs/${filename}'),
      );
      expect(design.helices.length, 8);
    });
    test('test_circular_auto_staple_hex', () async {
      String filename = 'cadnano_v2_import/test_circular_auto_staple_hex.json';
      Design design = Design.from_cadnano_v2_json_str(
        await util_state.get_text_file_content('../test/tests_inputs/${filename}'),
      );
      expect(design.helices.length, 6);
    });
    test('test_paranemic_crossover', () async {
      String filename = 'cadnano_v2_import/test_paranemic_crossover.json';
      Design design = Design.from_cadnano_v2_json_str(
        await util_state.get_text_file_content('../test/tests_inputs/${filename}'),
      );
      expect(design.helices.length, 4);
    });
    test('test_2_stape_2_helix_origami_deletions_insertions', () async {
      String filename = 'cadnano_v2_import/test_2_stape_2_helix_origami_deletions_insertions.json';
      Design design = Design.from_cadnano_v2_json_str(
        await util_state.get_text_file_content('../test/tests_inputs/${filename}'),
      );

      // Recolor for testing purposes
      design = design.rebuild((b) => b..strands.replace(recolor_strands(design.strands)));
      expect(design.helices.length, 2);
      expect(design.grid, Grid.square);
      expect(design.helices[0]?.grid_position, GridPosition(0, 0));
      expect(design.helices[1]?.grid_position, GridPosition(0, 1));
      expect(design.strands.length, 3);

      //left staple
      Domain stap_left_ss1 = Domain(
        helix: 1,
        forward: true,
        start: 0,
        end: 16,
        deletions: [12],
        insertions: [Insertion(6, 3)],
        is_scaffold: false,
      );
      Domain stap_left_ss0 = Domain(
        helix: 0,
        forward: false,
        start: 0,
        end: 16,
        deletions: [11, 12],
        insertions: [Insertion(6, 1)],
        is_scaffold: false,
      );
      Strand stap_left = recolor_strand(Strand([stap_left_ss1, stap_left_ss0]));
      expect(design.strands.contains(stap_left), true);

      // # right staple
      Domain stap_right_ss0 = Domain(
        helix: 0,
        forward: false,
        start: 16,
        end: 32,
        deletions: [24],
        insertions: [Insertion(18, 2)],
        is_scaffold: false,
      );
      Domain stap_right_ss1 = Domain(
        helix: 1,
        forward: true,
        start: 16,
        end: 32,
        deletions: [24],
        insertions: [Insertion(18, 4)],
        is_scaffold: false,
      );
      Strand stap_right = recolor_strand(Strand([stap_right_ss0, stap_right_ss1]));
      expect(design.strands.contains(stap_right), true);

      // # scaffold
      Domain scaf_ss1_left = Domain(
        helix: 1,
        forward: false,
        start: 0,
        end: 16,
        deletions: [12],
        insertions: [Insertion(6, 3)],
        is_scaffold: true,
      );
      Domain scaf_ss0 = Domain(
        helix: 0,
        forward: true,
        start: 0,
        end: 32,
        deletions: [11, 12, 24],
        insertions: [Insertion(6, 1), Insertion(18, 2)],
        is_scaffold: true,
      );
      Domain scaf_ss1_right = Domain(
        helix: 1,
        forward: false,
        start: 16,
        end: 32,
        deletions: [24],
        insertions: [Insertion(18, 4)],
        is_scaffold: true,
      );
      Strand scaf = recolor_strand(Strand([scaf_ss1_left, scaf_ss0, scaf_ss1_right], is_scaffold: true));
      expect(design.strands.contains(scaf), true);
    });
  });

  group('Colors in cadnano v2 files', () {
    Design two_helices() => Design(
      helices: [for (int i = 0; i < 2; i++) Helix(idx: i, max_offset: 32, grid: Grid.square)],
      grid: Grid.square,
    );
    Design export_and_import(Design design) => Design.from_cadnano_v2_json_str(to_cadnano_v2_json(design));
    var color = Color.rgb(170, 0, 187);

    // issues #1282 and #1292; where the strand starts determines where the export writes its color
    for (bool is_scaffold in [false, true]) {
      test('circular_strands_keep_color__is_scaffold_${is_scaffold}', () {
        for (int start = 6; start < 23; start++) {
          // cadnano scaffolds go forward on even helices, and here staples go the other way
          var (first, second) = is_scaffold ? (24, 4) : (4, 24);
          var maker = two_helices().draw_strand(0, start).to(first).cross(1).to(second).cross(0).to(start);
          if (is_scaffold) maker = maker.as_scaffold();
          var strands = export_and_import(maker.as_circular().with_color(color).commit()).strands;
          expect(strands.length, 1);
          expect(strands[0].circular, true);
          expect(strands[0].color.toHexColor().toString(), color.toHexColor().toString(), reason: 'start = $start');
        }
      });
    }

    test('linear_scaffolds_keep_color', () {
      var design = two_helices().draw_strand(0, 0).move(16).as_scaffold().with_color(color).commit();
      design = design.draw_strand(1, 16).move(-16).as_scaffold().with_color(constants.default_scaffold_color).commit();
      var exported = to_cadnano_v2_serializable(design);
      expect(exported['vstrands'][0]['scaf_colors'], [
        [0, 0xaa00bb],
      ]);
      expect(exported['vstrands'][1].containsKey('scaf_colors'), false);
      expect(export_and_import(design).strands.map((s) => s.color.toHexColor().toString()), [
        color.toHexColor().toString(),
        constants.default_scaffold_color.toHexColor().toString(),
      ]);
    });
  });
}
