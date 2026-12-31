import 'dart:convert';
import 'dart:math';

import 'package:scadnano_state_actions/src/state/grid_position.dart';
import 'package:scadnano_state_actions/src/state/group.dart';
import 'package:scadnano_state_actions/src/state/position3d.dart';
import 'package:test/test.dart';

import 'package:scadnano_view_middleware/src/middleware/oxdna_export.dart';
import 'package:scadnano_state_actions/src/state/helix.dart';
import 'package:scadnano_state_actions/src/state/grid.dart';
import 'package:scadnano_state_actions/src/state/design.dart';

/// Split a string by whitespace
List<String> split_ws(String str) => str.trim().split(RegExp('\\s+'));

/// Sum numbers in a list
num sum(List<num> lst) => lst.reduce((a, b) => a + b);

main() {
  group('OxDNAExport', () {
    double OX_UNITS_TO_NM = 0.0;
    double NM_TO_OX_UNITS = 0.0;
    double OX_BASE_DIST = 0.0;
    double BASES_PER_TURN = 0.0;
    double HELIX_ANGLE = 0.0;
    double RISE_PER_BASE_PAIR = 0.0;
    double EXPECTED_ADJ_NUC_CM_DIST2 = 0.0;
    const eps = 0.0001;

    setUp(() {
      OX_UNITS_TO_NM = 0.8518;
      NM_TO_OX_UNITS = 1.0 / OX_UNITS_TO_NM;
      OX_BASE_DIST = 0.6;
      BASES_PER_TURN = 10.5;
      HELIX_ANGLE = pi * 2 / BASES_PER_TURN;
      RISE_PER_BASE_PAIR = 0.332;
      // square of expected distance between adjacent nucleotide centers of mass
      EXPECTED_ADJ_NUC_CM_DIST2 =
          pow(2 * OX_BASE_DIST * sin(HELIX_ANGLE / 2), 2) + pow(RISE_PER_BASE_PAIR * NM_TO_OX_UNITS, 2).toDouble();
    });

    test('oxdna_export_basic_design', () {
      /*
      2 double strands of length 7 connected across helices.
                  0      7
        helix 0   [------\
                  +------]\
                  |       |
        helix 1   +------>/
                  <------/
      */
      var helices = [for (int i = 0; i < 2; i++) Helix(idx: i, max_offset: 7, grid: Grid.square)];
      var design = Design(helices: helices, grid: Grid.square);
      design = design.draw_strand(0, 0).to(7).cross(1).move(-7).commit();
      design = design.draw_strand(0, 7).move(-7).cross(1).move(7).commit();

      // expected values for verification
      int expected_num_nucleotides = 7 * 4;
      int expected_strand_length = 7 * 2;

      (String, String) oxdna_dat_top = to_oxdna_format(design);
      List<String> dat_lines = oxdna_dat_top.$1.trim().split('\n');
      List<String> top_lines = oxdna_dat_top.$2.trim().split('\n');

      // check length of output files are as expected (matches # of nucleotides plus header size)
      expect(dat_lines.length, expected_num_nucleotides + 3);
      expect(top_lines.length, expected_num_nucleotides + 1);

      // find relevant values for nucleotides
      List<List<double>> cm_poss = []; // center of mass position
      List<int> nbrs_3p = [];
      List<int> nbrs_5p = [];

      for (var line in dat_lines.sublist(3)) {
        List<String> data = split_ws(line);
        // make sure there are 15 values per line (3 values per vector * 5 vectors per line)
        // order of vectors: center of mass position, backbone base versor, normal versor, velocity, angular velocity (more info on versors: https://eater.net/quaternions)
        expect(data.length, 15);

        cm_poss.add([for (var x in data.sublist(0, 3)) double.parse(x)]);

        List<double> bb_vec = [for (var x in data.sublist(3, 6)) double.parse(x)]; // backbone base vector
        List<double> nm_vec = [for (var x in data.sublist(6, 9)) double.parse(x)]; // normal vector

        // make sure normal vectors and backbone vectors are unit length
        num sqr_bb_vec = sum([for (var x in bb_vec) x * x]);
        num sqr_nm_vec = sum([for (var x in nm_vec) x * x]);
        expect(sqr_bb_vec, closeTo(1.0, eps));
        expect(sqr_nm_vec, closeTo(1.0, eps));

        for (var val_str in data.sublist(9)) {
          // values for velocity and angular velocity vectors are 0
          double value = double.parse(val_str);
          expect(value, closeTo(0, eps));
        }
      }

      List<int> strand1_idxs = [];
      List<int> strand2_idxs = [];
      int nuc_idx = 0;
      int? strand1_start = null;
      int? strand2_start = null;
      for (var line in top_lines.sublist(1)) {
        var data = split_ws(line);
        // make sure there are 4 values per line: strand, base, 3' neighbor, 5' neighbor
        expect(data.length, 4);

        // make sure there are only 2 strands
        int strand_num = int.parse(data[0]);
        expect(strand_num, anyOf([equals(1), equals(2)]));
        //expect([1,2], contains(strand_num));
        // make sure base is valid
        String base = data[1];
        expect(base, anyOf([equals('A'), equals('C'), equals('G'), equals('T')]));

        nbrs_3p.add(int.parse(data[2]));
        nbrs_5p.add(int.parse(data[3]));

        // append start of strand (no 5' neighbor) to list of indexes for strand
        int neighbor_5 = int.parse(data[3]);
        if (neighbor_5 == -1) {
          if (strand_num == 1) {
            strand1_start = nuc_idx;
            strand1_idxs.add(strand1_start);
          } else {
            strand2_start = nuc_idx;
            strand2_idxs.add(strand2_start);
          }
        }
        nuc_idx++;
      }

      expect(strand1_start, isNotNull);
      expect(strand2_start, isNotNull);

      // reconstruct strands using indices from oxDNA files
      int next_idx = nbrs_3p[strand1_start!];
      while (next_idx >= 0) {
        strand1_idxs.add(next_idx);
        next_idx = nbrs_3p[strand1_idxs.last];
      }

      next_idx = nbrs_3p[strand2_start!];
      while (next_idx >= 0) {
        strand2_idxs.add(next_idx);
        next_idx = nbrs_3p[strand2_idxs.last];
      }

      // assert that strands are the correct length
      expect(strand1_idxs.length, expected_strand_length);
      expect(strand2_idxs.length, expected_strand_length);

      for (int i = 0; i < expected_strand_length - 1; i++) {
        // ignore nucleotide distance between domains (on crossover)
        if (i == 6) continue;

        int strand1_nuc_idx1 = strand1_idxs[i];
        int strand1_nuc_idx2 = strand1_idxs[i + 1];
        int strand2_nuc_idx1 = strand2_idxs[i];
        int strand2_nuc_idx2 = strand2_idxs[i + 1];

        // find the center of mass for adjacent nucleotides
        List<double> s1_cmp1 = cm_poss[strand1_nuc_idx1];
        List<double> s1_cmp2 = cm_poss[strand1_nuc_idx2];
        List<double> s2_cmp1 = cm_poss[strand2_nuc_idx1];
        List<double> s2_cmp2 = cm_poss[strand2_nuc_idx2];

        // calculate and verify squared distance between adjacent nucleotides in a domain
        List<num> diff1 = [for (int j = 0; j < 3; j++) s1_cmp1[j] - s1_cmp2[j]];
        List<num> diff2 = [for (int j = 0; j < 3; j++) s2_cmp1[j] - s2_cmp2[j]];
        num sqr_dist1 = sum([for (var x in diff1) x * x]);
        num sqr_dist2 = sum([for (var x in diff2) x * x]);

        expect(sqr_dist1, closeTo(EXPECTED_ADJ_NUC_CM_DIST2, eps));
        expect(sqr_dist2, closeTo(EXPECTED_ADJ_NUC_CM_DIST2, eps));
      }
    });

    test('oxdna_export_helix_groups', () {
      /*
      2 double strands of length 7 connected across helices.

        honeycomb                       square
        group a                         group b

                  01234567             01234567
        helix 0   [------+    helix 2
                         |             +------]
                         |             |
        helix 1          |    helix 3  +------>
                  <------+


      Other than placing second strand on new helices in new helix group, same design as basic design,
      so testing the same things essentially.
      */
      var helices = [
        for (int i = 0; i < 4; i++)
          Helix(idx: i, max_offset: 7, grid: i < 2 ? Grid.honeycomb : Grid.square, group: i < 2 ? 'a' : 'b'),
      ];
      var groups = {
        'a': HelixGroup(grid: Grid.honeycomb, position: Position3D(x: 0, y: 0, z: 0), helices_view_order: [0, 1]),
        'b': HelixGroup(grid: Grid.square, position: Position3D(x: 100, y: 0, z: 0), helices_view_order: [2, 3]),
      };
      var design = Design(helices: helices, grid: Grid.square, groups: groups);
      design = design.draw_strand(0, 0).to(7).cross(1).move(-7).commit();
      design = design.draw_strand(2, 7).move(-7).cross(3).move(7).commit();

      // expected values for verification
      int expected_num_nucleotides = 7 * 4;
      int expected_strand_length = 7 * 2;

      (String, String) oxdna_dat_top = to_oxdna_format(design);
      List<String> dat_lines = oxdna_dat_top.$1.trim().split('\n');
      List<String> top_lines = oxdna_dat_top.$2.trim().split('\n');

      // check length of output files are as expected (matches # of nucleotides plus header size)
      expect(dat_lines.length, expected_num_nucleotides + 3);
      expect(top_lines.length, expected_num_nucleotides + 1);

      // find relevant values for nucleotides
      List<List<double>> cm_poss = []; // center of mass position
      List<int> nbrs_3p = [];
      List<int> nbrs_5p = [];

      for (var line in dat_lines.sublist(3)) {
        List<String> data = split_ws(line);
        // make sure there are 15 values per line (3 values per vector * 5 vectors per line)
        // order of vectors: center of mass position, backbone base versor, normal versor, velocity, angular velocity (more info on versors: https://eater.net/quaternions)
        expect(data.length, 15);

        cm_poss.add([for (var x in data.sublist(0, 3)) double.parse(x)]);

        List<double> bb_vec = [for (var x in data.sublist(3, 6)) double.parse(x)]; // backbone base vector
        List<double> nm_vec = [for (var x in data.sublist(6, 9)) double.parse(x)]; // normal vector

        // make sure normal vectors and backbone vectors are unit length
        num sqr_bb_vec = sum([for (var x in bb_vec) x * x]);
        num sqr_nm_vec = sum([for (var x in nm_vec) x * x]);
        expect(sqr_bb_vec, closeTo(1.0, eps));
        expect(sqr_nm_vec, closeTo(1.0, eps));

        for (var val_str in data.sublist(9)) {
          // values for velocity and angular velocity vectors are 0
          double value = double.parse(val_str);
          expect(value, closeTo(0, eps));
        }
      }

      List<int> strand1_idxs = [];
      List<int> strand2_idxs = [];
      int nuc_idx = 0;
      int? strand1_start = null;
      int? strand2_start = null;
      for (var line in top_lines.sublist(1)) {
        var data = split_ws(line);
        // make sure there are 4 values per line: strand, base, 3' neighbor, 5' neighbor
        expect(data.length, 4);

        // make sure there are only 2 strands
        int strand_num = int.parse(data[0]);
        expect(strand_num, anyOf([equals(1), equals(2)]));
        //expect([1,2], contains(strand_num));
        // make sure base is valid
        String base = data[1];
        expect(base, anyOf([equals('A'), equals('C'), equals('G'), equals('T')]));

        nbrs_3p.add(int.parse(data[2]));
        nbrs_5p.add(int.parse(data[3]));

        // append start of strand (no 5' neighbor) to list of indexes for strand
        int neighbor_5 = int.parse(data[3]);
        if (neighbor_5 == -1) {
          if (strand_num == 1) {
            strand1_start = nuc_idx;
            strand1_idxs.add(strand1_start);
          } else {
            strand2_start = nuc_idx;
            strand2_idxs.add(strand2_start);
          }
        }
        nuc_idx++;
      }

      expect(strand1_start, isNotNull);
      expect(strand2_start, isNotNull);

      // reconstruct strands using indices from oxDNA files
      int next_idx = nbrs_3p[strand1_start!];
      while (next_idx >= 0) {
        strand1_idxs.add(next_idx);
        next_idx = nbrs_3p[strand1_idxs.last];
      }

      next_idx = nbrs_3p[strand2_start!];
      while (next_idx >= 0) {
        strand2_idxs.add(next_idx);
        next_idx = nbrs_3p[strand2_idxs.last];
      }

      // assert that strands are the correct length
      expect(strand1_idxs.length, expected_strand_length);
      expect(strand2_idxs.length, expected_strand_length);

      for (int i = 0; i < expected_strand_length - 1; i++) {
        // ignore nucleotide distance between domains (on crossover)
        if (i == 6) continue;

        int strand1_nuc_idx1 = strand1_idxs[i];
        int strand1_nuc_idx2 = strand1_idxs[i + 1];
        int strand2_nuc_idx1 = strand2_idxs[i];
        int strand2_nuc_idx2 = strand2_idxs[i + 1];

        // find the center of mass for adjacent nucleotides
        List<double> s1_cmp1 = cm_poss[strand1_nuc_idx1];
        List<double> s1_cmp2 = cm_poss[strand1_nuc_idx2];
        List<double> s2_cmp1 = cm_poss[strand2_nuc_idx1];
        List<double> s2_cmp2 = cm_poss[strand2_nuc_idx2];

        // calculate and verify squared distance between adjacent nucleotides in a domain
        List<num> diff1 = [for (int j = 0; j < 3; j++) s1_cmp1[j] - s1_cmp2[j]];
        List<num> diff2 = [for (int j = 0; j < 3; j++) s2_cmp1[j] - s2_cmp2[j]];
        num sqr_dist1 = sum([for (var x in diff1) x * x]);
        num sqr_dist2 = sum([for (var x in diff2) x * x]);

        expect(sqr_dist1, closeTo(EXPECTED_ADJ_NUC_CM_DIST2, eps));
        expect(sqr_dist2, closeTo(EXPECTED_ADJ_NUC_CM_DIST2, eps));
      }
    });

    test('oxdna_export_honeycomb_design', () {
      /*
      A single strand on a honeycomb grid.
                  0       8
        helix 0   [-------+
                          |
        helix 1   +--------
                  |
        helix 2   +------->
      */
      var helix_builders = [
        HelixBuilder()
          ..idx = 0
          ..grid_position = GridPosition(1, 1).toBuilder()
          ..max_offset = 8,
        HelixBuilder()
          ..idx = 1
          ..grid_position = GridPosition(0, 1).toBuilder()
          ..max_offset = 8,
        HelixBuilder()
          ..idx = 2
          ..grid_position = GridPosition(0, 2).toBuilder()
          ..max_offset = 8,
      ];
      var design = Design(helix_builders: helix_builders, grid: Grid.honeycomb);
      design = design.draw_strand(0, 0).to(8).cross(1).move(-8).cross(2).to(8).commit();

      // expected values for verification
      int expected_num_nucleotides = 8 * 3;
      int expected_strand_length = 8 * 3;

      (String, String) oxdna_dat_top = to_oxdna_format(design);
      List<String> dat_lines = oxdna_dat_top.$1.trim().split('\n');
      List<String> top_lines = oxdna_dat_top.$2.trim().split('\n');

      // check length of output files are as expected (matches # of nucleotides plus header size)
      expect(dat_lines.length, expected_num_nucleotides + 3);
      expect(top_lines.length, expected_num_nucleotides + 1);

      // find relevant values for nucleotides
      List<List<double>> cm_poss = []; // center of mass position
      List<int> nbrs_3p = [];
      List<int> nbrs_5p = [];

      for (var line in dat_lines.sublist(3)) {
        List<String> data = split_ws(line);
        // make sure there are 15 values per line (3 values per vector * 5 vectors per line)
        // order of vectors: center of mass position, backbone base versor, normal versor, velocity, angular velocity (more info on versors: https://eater.net/quaternions)
        expect(data.length, 15);

        cm_poss.add([for (var x in data.sublist(0, 3)) double.parse(x)]);

        List<double> bb_vec = [for (var x in data.sublist(3, 6)) double.parse(x)]; // backbone base vector
        List<double> nm_vec = [for (var x in data.sublist(6, 9)) double.parse(x)]; // normal vector

        // make sure normal vectors and backbone vectors are unit length
        num sqr_bb_vec = sum([for (var x in bb_vec) x * x]);
        num sqr_nm_vec = sum([for (var x in nm_vec) x * x]);
        expect(sqr_bb_vec, closeTo(1.0, eps));
        expect(sqr_nm_vec, closeTo(1.0, eps));

        for (var val_str in data.sublist(9)) {
          // values for velocity and angular velocity vectors are 0
          double value = double.parse(val_str);
          expect(value, closeTo(0, eps));
        }
      }

      List<int> strand1_idxs = [];
      int nuc_idx = 0;
      int? strand1_start = null;
      for (var line in top_lines.sublist(1)) {
        var data = split_ws(line);
        // make sure there are 4 values per line: strand, base, 3' neighbor, 5' neighbor
        expect(data.length, 4);
        // make sure there is only 1 strand
        int strand_num = int.parse(data[0]);
        expect(strand_num, 1);
        // make sure base is valid
        String base = data[1];
        expect(base, anyOf([equals('A'), equals('C'), equals('G'), equals('T')]));

        nbrs_3p.add(int.parse(data[2]));
        nbrs_5p.add(int.parse(data[3]));

        // append start of strand (no 5' neighbor) to list of indexes for strand
        int neighbor_5 = int.parse(data[3]);
        if (neighbor_5 == -1) {
          strand1_start = nuc_idx;
          strand1_idxs.add(strand1_start);
        }
        nuc_idx++;
      }
      expect(strand1_start, isNotNull);

      // reconstruct strands using indices from oxDNA files
      int next_idx = nbrs_3p[strand1_start!];
      while (next_idx >= 0) {
        strand1_idxs.add(next_idx);
        next_idx = nbrs_3p[strand1_idxs.last];
      }

      // assert that strands are the correct length
      expect(strand1_idxs.length, expected_strand_length);

      for (int i = 0; i < expected_strand_length - 1; i++) {
        // ignore nucleotide distance between domains (on crossover)
        if (i == 7) continue;
        if (i == 15) continue;

        int strand1_nuc_idx1 = strand1_idxs[i];
        int strand1_nuc_idx2 = strand1_idxs[i + 1];

        // find the center of mass for adjacent nucleotides
        List<double> s1_cmp1 = cm_poss[strand1_nuc_idx1];
        List<double> s1_cmp2 = cm_poss[strand1_nuc_idx2];

        // calculate and verify squared distance between adjacent nucleotides in a domain
        List<num> diff1 = [for (int j = 0; j < 3; j++) s1_cmp1[j] - s1_cmp2[j]];
        num sqr_dist1 = sum([for (var x in diff1) x * x]);
        expect(sqr_dist1, closeTo(EXPECTED_ADJ_NUC_CM_DIST2, eps));
      }
    });
    test('oxdna_export_deletions_design', () {
      /*
      0      7
      [---X-->
      */
      var helix = [Helix(idx: 0, max_offset: 7, grid: Grid.square)];
      var design = Design(helices: helix, grid: Grid.square);
      design = design.draw_strand(0, 0).to(7).add_deletion(0, 4).commit();

      // expected values for verification
      int expected_num_nucleotides = 6;
      int expected_strand_length = 6;

      (String, String) oxdna_dat_top = to_oxdna_format(design);
      List<String> dat_lines = oxdna_dat_top.$1.trim().split('\n');
      List<String> top_lines = oxdna_dat_top.$2.trim().split('\n');

      // check length of output files are as expected (matches # of nucleotides plus header size)
      expect(dat_lines.length, expected_num_nucleotides + 3);
      expect(top_lines.length, expected_num_nucleotides + 1);

      // find relevant values for nucleotides
      List<List<double>> cm_poss = []; // center of mass position
      List<int> nbrs_3p = [];
      List<int> nbrs_5p = [];

      for (var line in dat_lines.sublist(3)) {
        List<String> data = split_ws(line);
        // make sure there are 15 values per line (3 values per vector * 5 vectors per line)
        // order of vectors: center of mass position, backbone base versor, normal versor, velocity, angular velocity (more info on versors: https://eater.net/quaternions)
        expect(data.length, 15);

        cm_poss.add([for (var x in data.sublist(0, 3)) double.parse(x)]);

        List<double> bb_vec = [for (var x in data.sublist(3, 6)) double.parse(x)]; // backbone base vector
        List<double> nm_vec = [for (var x in data.sublist(6, 9)) double.parse(x)]; // normal vector

        // make sure normal vectors and backbone vectors are unit length
        num sqr_bb_vec = sum([for (var x in bb_vec) x * x]);
        num sqr_nm_vec = sum([for (var x in nm_vec) x * x]);
        expect(sqr_bb_vec, closeTo(1.0, eps));
        expect(sqr_nm_vec, closeTo(1.0, eps));

        for (var val_str in data.sublist(9)) {
          // values for velocity and angular velocity vectors are 0
          double value = double.parse(val_str);
          expect(value, closeTo(0, eps));
        }
      }

      List<int> strand1_idxs = [];
      int nuc_idx = 0;
      int? strand1_start = null;
      for (var line in top_lines.sublist(1)) {
        var data = split_ws(line);
        // make sure there are 4 values per line: strand, base, 3' neighbor, 5' neighbor
        expect(data.length, 4);
        // make sure there is only 1 strand
        int strand_num = int.parse(data[0]);
        expect(strand_num, 1);
        // make sure base is valid
        String base = data[1];
        expect(base, anyOf([equals('A'), equals('C'), equals('G'), equals('T')]));

        nbrs_3p.add(int.parse(data[2]));
        nbrs_5p.add(int.parse(data[3]));

        // append start of strand (no 5' neighbor) to list of indexes for strand
        int neighbor_5 = int.parse(data[3]);
        if (neighbor_5 == -1) {
          strand1_start = nuc_idx;
          strand1_idxs.add(strand1_start);
        }
        nuc_idx++;
      }
      expect(strand1_start, isNotNull);

      // reconstruct strands using indices from oxDNA files
      int next_idx = nbrs_3p[strand1_start!];
      while (next_idx >= 0) {
        strand1_idxs.add(next_idx);
        next_idx = nbrs_3p[strand1_idxs.last];
      }

      // assert that strands are the correct length
      expect(strand1_idxs.length, expected_strand_length);

      for (int i = 0; i < expected_strand_length - 1; i++) {
        int strand1_nuc_idx1 = strand1_idxs[i];
        int strand1_nuc_idx2 = strand1_idxs[i + 1];

        // find the center of mass for adjacent nucleotides
        List<double> s1_cmp1 = cm_poss[strand1_nuc_idx1];
        List<double> s1_cmp2 = cm_poss[strand1_nuc_idx2];

        // calculate and verify squared distance between adjacent nucleotides in a domain
        List<num> diff1 = [for (int j = 0; j < 3; j++) s1_cmp1[j] - s1_cmp2[j]];
        num sqr_dist1 = sum([for (var x in diff1) x * x]);
        expect(sqr_dist1, closeTo(EXPECTED_ADJ_NUC_CM_DIST2, eps));
      }
    });

    test('oxdna_export_insertions_design', () {
      /*
      0      7
          ^ insertion of length 1
      [------>
      */
      var helix = [Helix(idx: 0, max_offset: 10, grid: Grid.square)];
      var design = Design(helices: helix, grid: Grid.square);
      design = design.draw_strand(0, 0).to(7).add_insertion(0, 4, 1).commit();

      // expected values for verification
      int expected_num_nucleotides = 8;
      int expected_strand_length = 8;

      (String, String) oxdna_dat_top = to_oxdna_format(design);
      List<String> dat_lines = oxdna_dat_top.$1.trim().split('\n');
      List<String> top_lines = oxdna_dat_top.$2.trim().split('\n');

      // check length of output files are as expected (matches # of nucleotides plus header size)
      expect(dat_lines.length, expected_num_nucleotides + 3);
      expect(top_lines.length, expected_num_nucleotides + 1);

      // find relevant values for nucleotides
      List<List<double>> cm_poss = []; // center of mass position
      List<int> nbrs_3p = [];
      List<int> nbrs_5p = [];

      for (var line in dat_lines.sublist(3)) {
        List<String> data = split_ws(line);
        // make sure there are 15 values per line (3 values per vector * 5 vectors per line)
        // order of vectors: center of mass position, backbone base versor, normal versor, velocity, angular velocity (more info on versors: https://eater.net/quaternions)
        expect(data.length, 15);

        cm_poss.add([for (var x in data.sublist(0, 3)) double.parse(x)]);

        List<double> bb_vec = [for (var x in data.sublist(3, 6)) double.parse(x)]; // backbone base vector
        List<double> nm_vec = [for (var x in data.sublist(6, 9)) double.parse(x)]; // normal vector

        // make sure normal vectors and backbone vectors are unit length
        num sqr_bb_vec = sum([for (var x in bb_vec) x * x]);
        num sqr_nm_vec = sum([for (var x in nm_vec) x * x]);
        expect(sqr_bb_vec, closeTo(1.0, eps));
        expect(sqr_nm_vec, closeTo(1.0, eps));

        for (var val_str in data.sublist(9)) {
          // values for velocity and angular velocity vectors are 0
          double value = double.parse(val_str);
          expect(value, closeTo(0, eps));
        }
      }

      List<int> strand1_idxs = [];
      int nuc_idx = 0;
      int? strand1_start = null;
      for (var line in top_lines.sublist(1)) {
        var data = split_ws(line);
        // make sure there are 4 values per line: strand, base, 3' neighbor, 5' neighbor
        expect(data.length, 4);
        // make sure there is only 1 strand
        int strand_num = int.parse(data[0]);
        expect(strand_num, 1);
        // make sure base is valid
        String base = data[1];
        expect(base, anyOf([equals('A'), equals('C'), equals('G'), equals('T')]));

        nbrs_3p.add(int.parse(data[2]));
        nbrs_5p.add(int.parse(data[3]));

        // append start of strand (no 5' neighbor) to list of indexes for strand
        int neighbor_5 = int.parse(data[3]);
        if (neighbor_5 == -1) {
          strand1_start = nuc_idx;
          strand1_idxs.add(strand1_start);
        }
        nuc_idx++;
      }
      expect(strand1_start, isNotNull);

      // reconstruct strands using indices from oxDNA files
      int next_idx = nbrs_3p[strand1_start!];
      while (next_idx >= 0) {
        strand1_idxs.add(next_idx);
        next_idx = nbrs_3p[strand1_idxs.last];
      }

      // assert that strands are the correct length
      expect(strand1_idxs.length, expected_strand_length);

      for (int i = 0; i < expected_strand_length - 1; i++) {
        int strand1_nuc_idx1 = strand1_idxs[i];
        int strand1_nuc_idx2 = strand1_idxs[i + 1];

        // find the center of mass for adjacent nucleotides
        List<double> s1_cmp1 = cm_poss[strand1_nuc_idx1];
        List<double> s1_cmp2 = cm_poss[strand1_nuc_idx2];

        // calculate and verify squared distance between adjacent nucleotides in a domain
        List<num> diff1 = [for (int j = 0; j < 3; j++) s1_cmp1[j] - s1_cmp2[j]];
        num sqr_dist1 = sum([for (var x in diff1) x * x]);
        expect(sqr_dist1, closeTo(EXPECTED_ADJ_NUC_CM_DIST2, eps));
      }
    });
    test('oxdna_export_loopout_design', () {
      /*
      2 strands, one with a loopout
            0      7
                ^ loopout at 4 of length = 4 bases
            [------>
            <------]
      */
      var helix = [Helix(idx: 0, max_offset: 14, grid: Grid.square)];
      var design = Design(helices: helix, grid: Grid.square);
      design = design.draw_strand(0, 0).to(4).loopout(0, 4).to(7).commit();
      design = design.draw_strand(0, 7).to(0).commit();

      // expected values for verification
      int expected_num_nucleotides = 7 * 2 + 4;
      int expected_strand_1_length = 7 + 4;
      int expected_strand_2_length = 7;

      (String, String) oxdna_dat_top = to_oxdna_format(design);
      List<String> dat_lines = oxdna_dat_top.$1.trim().split('\n');
      List<String> top_lines = oxdna_dat_top.$2.trim().split('\n');

      // check length of output files are as expected (matches # of nucleotides plus header size)
      expect(dat_lines.length, expected_num_nucleotides + 3);
      expect(top_lines.length, expected_num_nucleotides + 1);

      // find relevant values for nucleotides
      List<List<double>> cm_poss = []; // center of mass position
      List<int> nbrs_3p = [];
      List<int> nbrs_5p = [];

      for (var line in dat_lines.sublist(3)) {
        List<String> data = split_ws(line);
        // make sure there are 15 values per line (3 values per vector * 5 vectors per line)
        // order of vectors: center of mass position, backbone base versor, normal versor, velocity, angular velocity (more info on versors: https://eater.net/quaternions)
        expect(data.length, 15);

        cm_poss.add([for (var x in data.sublist(0, 3)) double.parse(x)]);

        List<double> bb_vec = [for (var x in data.sublist(3, 6)) double.parse(x)]; // backbone base vector
        List<double> nm_vec = [for (var x in data.sublist(6, 9)) double.parse(x)]; // normal vector

        // make sure normal vectors and backbone vectors are unit length
        num sqr_bb_vec = sum([for (var x in bb_vec) x * x]);
        num sqr_nm_vec = sum([for (var x in nm_vec) x * x]);
        expect(sqr_bb_vec, closeTo(1.0, eps));
        expect(sqr_nm_vec, closeTo(1.0, eps));

        for (var val_str in data.sublist(9)) {
          // values for velocity and angular velocity vectors are 0
          double value = double.parse(val_str);
          expect(value, closeTo(0, eps));
        }
      }

      List<int> strand1_idxs = [];
      List<int> strand2_idxs = [];
      int nuc_idx = 0;
      int? strand1_start = null;
      int? strand2_start = null;
      for (var line in top_lines.sublist(1)) {
        var data = split_ws(line);
        // make sure there are 4 values per line: strand, base, 3' neighbor, 5' neighbor
        expect(data.length, 4);
        // make sure there are only 2 strands
        int strand_num = int.parse(data[0]);
        expect(strand_num, anyOf([equals(1), equals(2)]));
        // make sure base is valid
        String base = data[1];
        expect(base, anyOf([equals('A'), equals('C'), equals('G'), equals('T')]));

        nbrs_3p.add(int.parse(data[2]));
        nbrs_5p.add(int.parse(data[3]));

        // append start of strand (no 5' neighbor) to list of indexes for strand
        int neighbor_5 = int.parse(data[3]);
        if (neighbor_5 == -1) {
          if (strand_num == 1) {
            strand1_start = nuc_idx;
            strand1_idxs.add(strand1_start);
          } else {
            strand2_start = nuc_idx;
            strand2_idxs.add(strand2_start);
          }
        }
        nuc_idx++;
      }
      expect(strand1_start, isNotNull);
      expect(strand2_start, isNotNull);

      // reconstruct strands using indices from oxDNA files
      int next_idx = nbrs_3p[strand1_start!];
      while (next_idx >= 0) {
        strand1_idxs.add(next_idx);
        next_idx = nbrs_3p[strand1_idxs.last];
      }

      next_idx = nbrs_3p[strand2_start!];
      while (next_idx >= 0) {
        strand2_idxs.add(next_idx);
        next_idx = nbrs_3p[strand2_idxs.last];
      }

      // assert that strands are the correct length
      expect(strand1_idxs.length, expected_strand_1_length);
      expect(strand2_idxs.length, expected_strand_2_length);

      // calculate distance between nucleotides preceding and following loopout and confirm that it matches expected distance between nucleotides.
      // loopout here is nucleotides 4 to 7, so check distance between nucleotides 3 to 8
      var cm_poss_pre_loopout = cm_poss[strand1_idxs[3]];
      var cm_poss_post_loopout = cm_poss[strand1_idxs[8]];
      List<num> diff = [for (int j = 0; j < 3; j++) cm_poss_pre_loopout[j] - cm_poss_post_loopout[j]];
      num sqr_dist = sum([for (var x in diff) x * x]);
      expect(sqr_dist, closeTo(EXPECTED_ADJ_NUC_CM_DIST2, eps));

      for (int i = 0; i < expected_strand_1_length - 1; i++) {
        // skip nucleotide distances having to do with loopout, as these won't have regular distance between nucleotides (i = 3 denotes distance from 3 to 4, which includes loopout)
        List<num> loopout_nucleotide_distances = [3, 4, 5, 6, 7];
        if (loopout_nucleotide_distances.contains(i)) continue;

        int strand1_nuc_idx1 = strand1_idxs[i];
        int strand1_nuc_idx2 = strand1_idxs[i + 1];

        // find the center of mass for adjacent nucleotides
        List<double> s1_cmp1 = cm_poss[strand1_nuc_idx1];
        List<double> s1_cmp2 = cm_poss[strand1_nuc_idx2];

        // calculate and verify squared distance between adjacent nucleotides in a domain
        List<num> diff1 = [for (int j = 0; j < 3; j++) s1_cmp1[j] - s1_cmp2[j]];
        num sqr_dist1 = sum([for (var x in diff1) x * x]);
        expect(sqr_dist1, closeTo(EXPECTED_ADJ_NUC_CM_DIST2, eps));
      }

      for (int i = 0; i < expected_strand_2_length - 1; i++) {
        // check adjacent nucleotide distances for second strand
        int strand2_nuc_idx1 = strand2_idxs[i];
        int strand2_nuc_idx2 = strand2_idxs[i + 1];

        // find the center of mass for adjacent nucleotides
        List<double> s2_cmp1 = cm_poss[strand2_nuc_idx1];
        List<double> s2_cmp2 = cm_poss[strand2_nuc_idx2];

        // calculate and verify squared distance between adjacent nucleotides in a domain
        List<num> diff2 = [for (int j = 0; j < 3; j++) s2_cmp1[j] - s2_cmp2[j]];
        num sqr_dist2 = sum([for (var x in diff2) x * x]);
        expect(sqr_dist2, closeTo(EXPECTED_ADJ_NUC_CM_DIST2, eps));
      }
    });
  });

  // https://github.com/UC-Davis-molecular-computing/scadnano/issues/1150
  group('circular strands', () {
    late Design design;

    // 5' and 3' neighbor (null if none) that each nucleotide should have, in order of nucleotide ID
    // strand 1 is circular with IDs 0-15 (including a loopout), strand 2 is linear with IDs 16-23,
    // and strand 3 is circular with IDs 24-39, so that a circular strand is tested both
    // when its IDs start at 0 and when they do not
    var expected_n5 = <int?>[
      15, for (int i = 1; i < 16; i++) i - 1, //
      null, for (int i = 17; i < 24; i++) i - 1, //
      39, for (int i = 25; i < 40; i++) i - 1, //
    ];
    var expected_n3 = <int?>[
      for (int i = 0; i < 15; i++) i + 1, 0, //
      for (int i = 16; i < 23; i++) i + 1, null, //
      for (int i = 24; i < 39; i++) i + 1, 24, //
    ];

    setUp(() {
      var helices = [for (int i = 0; i < 2; i++) Helix(idx: i, max_offset: 40, grid: Grid.square)];
      design = Design(helices: helices, grid: Grid.square);
      design = design.draw_strand(0, 0).move(6).loopout(1, 4).move(-6).as_circular().commit();
      design = design.draw_strand(0, 10).move(8).commit();
      design = design.draw_strand(0, 20).move(8).cross(1).move(-8).as_circular().commit();
    });

    test('oxview_export_circular_strands', () {
      var oxview = jsonDecode(to_oxview_format(design, design.strands.toList()));
      List<dynamic> strands = oxview['systems'][0]['strands'];
      expect(strands.length, 3);

      // oxView looks up the monomers with IDs end5 and end3 to find the ends of a circular strand,
      // so they must be the IDs of the first and last monomers of the strand
      expect([for (var strand in strands) strand['end5']], [0, 16, 24]);
      expect([for (var strand in strands) strand['end3']], [15, 23, 39]);

      var monomers = [for (var strand in strands) ...strand['monomers']];
      expect([for (var monomer in monomers) monomer['id']], [for (int i = 0; i < 40; i++) i]);
      expect([for (var monomer in monomers) monomer['n5']], expected_n5);
      expect([for (var monomer in monomers) monomer['n3']], expected_n3);

      // oxView distinguishes a missing key from a null value, so the ends of a linear strand must lack the key
      expect(monomers[16].containsKey('n5'), false);
      expect(monomers[23].containsKey('n3'), false);
    });

    test('oxdna_export_circular_strands', () {
      var (_, top) = to_oxdna_format(design);
      var top_lines = top.trim().split('\n');
      expect(split_ws(top_lines.first), ['40', '3']);

      // each line is: strand, base, 3' neighbor, 5' neighbor, where -1 means no neighbor
      var nucleotides = [for (var line in top_lines.skip(1)) split_ws(line)];
      expect([for (var nuc in nucleotides) int.parse(nuc[2])], [for (var n3 in expected_n3) n3 ?? -1]);
      expect([for (var nuc in nucleotides) int.parse(nuc[3])], [for (var n5 in expected_n5) n5 ?? -1]);
    });
  });

  // shifting a design along its helices, including min_offset, should only translate the nucleotides
  group('oxdna_export_nonzero_min_offset', () {
    const eps = 0.0000001;

    OxdnaSystem shifted_system(int shift) {
      var helices = [
        for (int i = 0; i < 2; i++)
          Helix(idx: i, min_offset: shift, max_offset: shift + 20, roll: 30, grid: Grid.square),
      ];
      var design = Design(helices: helices, grid: Grid.square);
      design = design
          .draw_strand(0, shift)
          .extension_5p(3)
          .move(16)
          .cross(1)
          .move(-16)
          .extension_3p(3)
          .add_deletion(0, shift + 4)
          .add_insertion(0, shift + 6, 3)
          .add_insertion(1, shift + 15, 2)
          .commit();
      design = design
          .draw_strand(0, shift + 16)
          .move(-16)
          .add_deletion(0, shift + 4)
          .add_insertion(0, shift + 6, 3)
          .commit();
      return convert_design_to_oxdna_system(design);
    }

    void expect_close(OxdnaVector actual, OxdnaVector expected) {
      expect(actual.x, closeTo(expected.x, eps));
      expect(actual.y, closeTo(expected.y, eps));
      expect(actual.z, closeTo(expected.z, eps));
    }

    for (int shift in [2, -3, 25]) {
      test('shift_${shift}', () {
        var expected_system = shifted_system(0);
        var actual_system = shifted_system(shift);
        var translation = OxdnaVector(0, 0, shift * 0.332 * NM_TO_OX_UNITS);
        expect(actual_system.strands.length, expected_system.strands.length);
        for (int i = 0; i < expected_system.strands.length; i++) {
          var expected_nucs = expected_system.strands[i].nucleotides;
          var actual_nucs = actual_system.strands[i].nucleotides;
          expect(actual_nucs.length, expected_nucs.length);
          for (int j = 0; j < expected_nucs.length; j++) {
            expect_close(actual_nucs[j].center, expected_nucs[j].center + translation);
            expect_close(actual_nucs[j].normal, expected_nucs[j].normal);
            expect_close(actual_nucs[j].forward, expected_nucs[j].forward);
          }
        }
      });
    }
  });

  // issue #1236
  group('oxdna_export_extension_next_to_insertion_or_deletion', () {
    for (var forward in [true, false]) {
      for (var is_5p in [true, false]) {
        for (var (name, insertion_length, deletion) in [
          ('neither', 0, false),
          ('insertion', 2, false),
          ('deletion', 0, true),
        ]) {
          test('forward_${forward}__5p_${is_5p}__${name}', () {
            var design = Design(
              helices: [Helix(idx: 0, min_offset: 2, max_offset: 20, grid: Grid.square)],
              grid: Grid.square,
            );
            // domain has offsets 4 to 11; extension is attached at offset 4 or 11
            int offset = forward == is_5p ? 4 : 11;
            var maker = design.draw_strand(0, forward ? 4 : 12);
            if (is_5p) {
              maker = maker.extension_5p(1);
            }
            maker = maker.move(forward ? 8 : -8);
            if (insertion_length > 0) {
              maker = maker.with_insertion(offset, insertion_length);
            }
            if (deletion) {
              maker = maker.with_deletion(offset);
            }
            if (!is_5p) {
              maker = maker.extension_3p(1);
            }
            var nucleotides = convert_design_to_oxdna_system(maker.commit()).strands[0].nucleotides;
            expect(nucleotides.length, 9 + insertion_length - (deletion ? 1 : 0));

            // extension should point away from the helix at the base next to it
            var extension = is_5p ? nucleotides.first : nucleotides.last;
            var attached = is_5p ? nucleotides[1] : nucleotides[nucleotides.length - 2];
            var expected_center = attached.center + attached.normal;
            expect(extension.center.x, closeTo(expected_center.x, 0.0000001));
            expect(extension.center.y, closeTo(expected_center.y, 0.0000001));
            expect(extension.center.z, closeTo(expected_center.z, 0.0000001));
          });
        }
      }
    }
  });

  // issue #1255
  test('oxdna_export_unknown_bases_are_T', () {
    var design = Design(
      helices: [for (int i = 0; i < 2; i++) Helix(idx: i, max_offset: 20, grid: Grid.square)],
      grid: Grid.square,
    );
    design = design
        .draw_strand(0, 0)
        .extension_5p(2)
        .move(4)
        .loopout(1, 2)
        .move(-4)
        .extension_3p(2)
        .with_sequence('C?A?GT?GAC?G?A')
        .commit();
    var nucleotides = convert_design_to_oxdna_system(design).strands[0].nucleotides;
    expect(nucleotides.map((nuc) => nuc.base).join(), 'CTATGTTGACTGTA');
  });

  // issue #1283
  test('oxdna_export_a3_points_from_3p_to_5p', () {
    for (var forward in [true, false]) {
      int sign = forward ? 1 : -1;
      var design = Design(
        helices: [for (int i = 0; i < 2; i++) Helix(idx: i, max_offset: 32, grid: Grid.square)],
        grid: Grid.square,
      );
      design = design
          .draw_strand(0, 16)
          .extension_5p(3)
          .move(8 * sign)
          .loopout(1, 4)
          .move(-8 * sign)
          .extension_3p(3)
          .commit();
      var nucleotides = convert_design_to_oxdna_system(design).strands[0].nucleotides;
      expect(nucleotides.length, 26);
      // pairs of neighbors in the 5' extension, first domain, loopout, second domain, and 3' extension
      for (var (start, end) in [(0, 3), (3, 11), (11, 15), (15, 23), (23, 26)]) {
        for (int i = start; i < end - 1; i++) {
          var step = (nucleotides[i + 1].center - nucleotides[i].center).normalize();
          expect(nucleotides[i].n.dot(step), closeTo(-1, 0.0000001), reason: 'forward = $forward, i = $i');
        }
      }
    }
  });
}
