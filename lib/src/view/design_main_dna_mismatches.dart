import 'package:over_react/over_react.dart';
import 'package:built_collection/built_collection.dart';
import 'package:scadnano_state_actions/src/state/group.dart';
import 'package:scadnano_state_actions/src/state/helix.dart';

import 'package:scadnano_state_actions/src/state/design.dart';
import 'package:scadnano_state_actions/src/state/strand.dart';
import 'package:scadnano_state_actions/src/state/domain.dart';
import 'pure_component.dart';
import 'design_main_warning_star.dart';
import '../util.dart' as util;
import 'package:scadnano_state_actions/src/util_state.dart' as util_state;

part 'design_main_dna_mismatches.over_react.g.dart';

UiFactory<DesignMainDNAMismatchesProps> DesignMainDNAMismatches = _$DesignMainDNAMismatches;

mixin DesignMainDNAMismatchesProps on UiProps {
  late Design design;
  late bool only_display_selected_helices;
  late BuiltSet<int> side_selected_helix_idxs;
  late BuiltMap<int, num> helix_idx_to_svg_position_y_map;
}

class DesignMainDNAMismatchesComponent extends UiComponent2<DesignMainDNAMismatchesProps> with PureComponent {
  @override
  render() {
    List<ReactElement> mismatch_components = this._create_mismatch_components();
    return (Dom.g()..className = 'mismatches-main-view')(mismatch_components);
  }

  List<ReactElement> _create_mismatch_components() {
    List<ReactElement> mismatch_components = [];
    Set<String> keys = {};
    for (Strand strand in props.design.strands) {
      for (Domain domain in strand.domains) {
        BuiltList<Mismatch> mismatches = props.design.dna_mismatches_on_domain(domain);

        List<ReactElement> untransformed_mismatch_components = [];
        for (Mismatch mismatch in mismatches) {
          var helix = props.design.helices[domain.helix]!;
          if (!props.only_display_selected_helices || props.side_selected_helix_idxs.contains(helix.idx)) {
            var group = props.design.groups[helix.group]!;
            var geometry = group.geometry ?? props.design.geometry;
            var svg_position_y = props.helix_idx_to_svg_position_y_map[helix.idx]!;
            var base_svg_pos = helix.svg_base_pos(mismatch.offset, domain.forward, svg_position_y, geometry);
            // For now, if there is a mismatch in an insertion we simply display it for the whole insertion,
            // not for a specific base. We maintain React keys to agree on any mismatches in the same
            // insertion, and we only render one of them. The helix index is part of the key because
            // base_svg_pos is group-local, so helices in different groups can share one position.
            String key = '${helix.idx};${base_svg_pos};${domain.forward}';
            if (!keys.contains(key)) {
              // otherwise, already rendered mismatch for this insertion
              keys.add(key);
              var mismatch_component = (DesignMainWarningStar()
                ..base_svg_pos = base_svg_pos
                ..geometry = geometry
                ..forward = domain.forward
                ..color = 'red'
                ..key = key)();
              untransformed_mismatch_components.add(mismatch_component);
            }
          }
        }

        Helix helix = props.design.helices[domain.helix]!;
        HelixGroup group = props.design.groups[helix.group]!;
        String transform_str = group.transform_str(props.design.geometry);

        if (untransformed_mismatch_components.isNotEmpty) {
          mismatch_components.add(
            (Dom.g()
              ..transform = transform_str
              ..className = 'mismatch-components-in-domain mismatch-${strand.id}'
              ..key = util_state.id_domain(domain))(untransformed_mismatch_components),
          );
        }
      }
    }

    return mismatch_components;
  }
}
