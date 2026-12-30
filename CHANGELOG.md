# Changelog

This file is generated automatically from the project's
[GitHub releases](https://github.com/UC-Davis-molecular-computing/scadnano/releases)
by [changelog-from-release](https://github.com/rhysd/changelog-from-release).
Do not edit it manually; edit the release notes instead.

<a id="v1.0.0"></a>
## [v1.0.0](https://github.com/UC-Davis-molecular-computing/scadnano/releases/tag/v1.0.0) - 2026-12-30

Version 1.0.0 changes how several edits behave, so please read the first section if you use them. The file format is unchanged. v0.23.0 was never released, so this contains everything since v0.22.1.

## Behavior changes

### Selecting
- **A plain click on a strand or domain now selects only that one** ([#1214](https://github.com/UC-Davis-molecular-computing/scadnano/issues/1214)). To add to the selection, use Shift+click or Ctrl+click. Crossovers, loopouts, and ends already worked this way.

### DNA sequences and modifications
- **Adding, removing, or resizing an insertion or deletion** keeps the DNA sequence and internal modifications of all other bases of the strand. Previously, the DNA after it in the same domain shifted ([#1172](https://github.com/UC-Davis-molecular-computing/scadnano/issues/1172)).
- **Dragging a 5' or 3' end** keeps the DNA and internal modifications of all remaining bases at their offsets, and new bases are `?`. Previously, dragging a 5' end shifted the DNA along the helix ([#1231](https://github.com/UC-Davis-molecular-computing/scadnano/issues/1231), part of [#1184](https://github.com/UC-Davis-molecular-computing/scadnano/issues/1184)).
- **Modifications with the same vendor code** and of the same type (5', 3', or internal) are now always the same. Adding or editing one changes all others with that vendor code, and pasted strands use the version in the current design. Previously they could differ until the design was saved, which kept only one of them ([#1198](https://github.com/UC-Davis-molecular-computing/scadnano/issues/1198)).
- **Assigning DNA to a strand bound to itself**, such as a hairpin, keeps the assigned bases even where they are mismatched. Previously they were replaced by the complement of the strand's other parts. "assign DNA complement from bound strands" now removes such mismatches, keeping the base closer to the 5' end ([#1193](https://github.com/UC-Davis-molecular-computing/scadnano/issues/1193)).

### Relaxing helix rolls
"Relax helix rolls" gives different rolls for some designs:
- It now accounts for insertions, deletions, and `min_offset`, so it agrees with "unstrain backbone here". The backbone angles in the tooltips of the side view are fixed in the same way ([#1173](https://github.com/UC-Davis-molecular-computing/scadnano/issues/1173)).
- It now counts the crossover that closes a circular strand ([#1200](https://github.com/UC-Davis-molecular-computing/scadnano/issues/1200)).

## Bug fixes
- Moving both ends of a domain at once no longer leaves insertions or deletions outside of the domain ([#1180](https://github.com/UC-Davis-molecular-computing/scadnano/issues/1180)).
- Moving an end past an insertion or deletion now changes the right domain of a bound strand that has loopouts or extensions ([#1181](https://github.com/UC-Davis-molecular-computing/scadnano/issues/1181)).
- Exporting to oxDNA or oxView no longer crashes if a helix has nonzero `min_offset`, and the helix roll is now applied at `min_offset` instead of at offset 0 ([#1175](https://github.com/UC-Davis-molecular-computing/scadnano/issues/1175)).
- Exporting to oxDNA or oxView now places an extension next to the base it is attached to, also if that is the left end of a domain with an insertion or deletion there ([#1236](https://github.com/UC-Davis-molecular-computing/scadnano/issues/1236)).
- The desktop app's packages, such as `.deb` and `.rpm`, now have the version of the release. Previously it was always 0.1.0 ([#1235](https://github.com/UC-Davis-molecular-computing/scadnano/issues/1235)).

## Maintenance
- Updated dependencies, including Electron 44.13 for the desktop app ([#1176](https://github.com/UC-Davis-molecular-computing/scadnano/issues/1176)).

## Commits

- 2775e78b: Merge pull request [#1191](https://github.com/UC-Davis-molecular-computing/scadnano/issues/1191) from UC-Davis-molecular-computing/dev (David Doty)
- fa0d7073: Merge pull request [#1237](https://github.com/UC-Davis-molecular-computing/scadnano/issues/1237) from UC-Davis-molecular-computing/1233-1234-1235-1236-fix-issues-found-in-review-of-v1.0.0 (David Doty)
- dfd5c196: fixes [#1233](https://github.com/UC-Davis-molecular-computing/scadnano/issues/1233), fixes [#1234](https://github.com/UC-Davis-molecular-computing/scadnano/issues/1234), fixes [#1235](https://github.com/UC-Davis-molecular-computing/scadnano/issues/1235), fixes [#1236](https://github.com/UC-Davis-molecular-computing/scadnano/issues/1236); fix issues found in review of v1.0.0 (David Doty)
- 160cb2a4: Merge pull request [#1232](https://github.com/UC-Davis-molecular-computing/scadnano/issues/1232) from UC-Davis-molecular-computing/1198-modifications-with-the-same-vendor-code-can-differ-but-saving-keeps-only-one-of-them (David Doty)
- 09f7f9e6: fill in add modification dialog with the current version; make adding many modifications faster (David Doty)
- 534840bf: Merge pull request [#1231](https://github.com/UC-Davis-molecular-computing/scadnano/issues/1231) from UC-Davis-molecular-computing/1184-keep-dna-and-modifications-at-their-offsets-when-moving-strand-ends (David Doty)
- c06496a0: fixes [#1198](https://github.com/UC-Davis-molecular-computing/scadnano/issues/1198); modifications of the same type with the same vendor code are always the same (David Doty)
- 072e22c5: keep DNA and internal modifications at their offsets when moving strand ends (part of [#1184](https://github.com/UC-Davis-molecular-computing/scadnano/issues/1184)) (David Doty)
- 225d0f2a: Merge pull request [#1230](https://github.com/UC-Davis-molecular-computing/scadnano/issues/1230) from UC-Davis-molecular-computing/1172-preserve-dna-in-rest-of-design-when-adding-removing-or-changing-deletions-and-insertions (David Doty)
- 40f16296: Merge pull request [#1229](https://github.com/UC-Davis-molecular-computing/scadnano/issues/1229) from UC-Davis-molecular-computing/1214-plain-click-on-a-strand-or-domain-adds-it-to-the-selection-instead-of-selecting-only-it (David Doty)
- 8cfbce5d: Merge pull request [#1228](https://github.com/UC-Davis-molecular-computing/scadnano/issues/1228) from UC-Davis-molecular-computing/1200-relaxing-helix-rolls-ignores-the-crossover-that-closes-a-circular-strand (David Doty)
- a2bec2d2: Merge pull request [#1227](https://github.com/UC-Davis-molecular-computing/scadnano/issues/1227) from UC-Davis-molecular-computing/1193-assigning-dna-to-a-strand-bound-to-itself-replaces-its-bases-with-the-complement-of-its-other-parts (David Doty)
- ceb742e8: fixes [#1172](https://github.com/UC-Davis-molecular-computing/scadnano/issues/1172), fixes [#1180](https://github.com/UC-Davis-molecular-computing/scadnano/issues/1180), fixes [#1181](https://github.com/UC-Davis-molecular-computing/scadnano/issues/1181); preserve DNA in rest of design when adding, removing, or changing deletions and insertions (David Doty)
- 1554cb47: fixes [#1193](https://github.com/UC-Davis-molecular-computing/scadnano/issues/1193); assigning DNA to a strand bound to itself keeps the assigned bases (David Doty)
- e10d3758: fixes [#1214](https://github.com/UC-Davis-molecular-computing/scadnano/issues/1214); plain click on a strand or domain selects only it, instead of adding it to the selection (David Doty)
- cd30e47d: fixes [#1200](https://github.com/UC-Davis-molecular-computing/scadnano/issues/1200); relax helix rolls using the crossover that closes a circular strand (David Doty)
- 98683f3d: bumped version to 1.0.0 (David Doty)
- c6eb45bc: Merge pull request [#1176](https://github.com/UC-Davis-molecular-computing/scadnano/issues/1176) from UC-Davis-molecular-computing/combine-dependabot-updates (David Doty)
- f2cd7898: Merge pull request [#1177](https://github.com/UC-Davis-molecular-computing/scadnano/issues/1177) from UC-Davis-molecular-computing/1175-fix-oxdnaoxview-export-of-helices-with-nonzero-min_offset (David Doty)
- 533d053d: fixes [#1175](https://github.com/UC-Davis-molecular-computing/scadnano/issues/1175); fix oxDNA/oxView export of helices with nonzero min_offset (David Doty)
- 0600a7d9: Add optional peer packages to the lockfile that npm 11.21 requires for npm ci (David Doty)
- 5035d506: Combine dependabot dependency updates (David Doty)
- 6e79c692: Merge pull request [#1174](https://github.com/UC-Davis-molecular-computing/scadnano/issues/1174) from UC-Davis-molecular-computing/1173-relaxing-helix-rolls-ignores-insertions-deletions-and-min_offset (David Doty)
- 0d96e555: bumped version to 0.23.0 (David Doty)
- e7408bba: fixes [#1173](https://github.com/UC-Davis-molecular-computing/scadnano/issues/1173); make relaxing helix rolls account for insertions, deletions, and min_offset (David Doty)



[Changes][v1.0.0]


<a id="v0.22.1"></a>
## [v0.22.1](https://github.com/UC-Davis-molecular-computing/scadnano/releases/tag/v0.22.1) - 2026-12-30

bugfix

## Commits

- 3f31df5c: Merge pull request [#1170](https://github.com/UC-Davis-molecular-computing/scadnano/issues/1170) from UC-Davis-molecular-computing/dev (David Doty)
- 32bb8052: bumped version to 0.22.1 (David Doty)
- 59e25274: fixes [#1169](https://github.com/UC-Davis-molecular-computing/scadnano/issues/1169): read vendor fields from .sc files saved by Python package v0.19.0 to v0.22.0, which use the JSON key "vendor" instead of "vendor_fields" (David Doty)


[Changes][v0.22.1]


<a id="v0.22.0"></a>
## [v0.22.0](https://github.com/UC-Davis-molecular-computing/scadnano/releases/tag/v0.22.0) - 2026-12-29

Bugfixes.

## Commits

- 8cb52092: Merge pull request [#1168](https://github.com/UC-Davis-molecular-computing/scadnano/issues/1168) from UC-Davis-molecular-computing/dev (David Doty)
- 0c377d51: bumped version to 0.22.0 to match Python package (David Doty)
- d392833c: Merge pull request [#1167](https://github.com/UC-Davis-molecular-computing/scadnano/issues/1167) from UC-Davis-molecular-computing/dev (David Doty)
- 7b9824a7: bumped version (David Doty)
- 7f8f10d8: Merge pull request [#1166](https://github.com/UC-Davis-molecular-computing/scadnano/issues/1166) from UC-Davis-molecular-computing/1150-circular-strands-dont-translate-into-oxview (David Doty)
- 06ce32b4: fixes [#1150](https://github.com/UC-Davis-molecular-computing/scadnano/issues/1150): Circular strands don't translate into oxview (David Doty)
- 0d157324: run CI on Dart 3.13; take build_web_compilers 4.8.5 and webdev 4.0.2 (David Doty)
- 24e704c9: add PR gate that installs the standalone npm dependencies (David Doty)
- c1382b5f: downgrade @electron/fuses to ^1.8.0 to fix standalone build (David Doty)
- 9fc124e9: Update pubspec.lock (David Doty)
- 6a7e97ae: Merge pull request [#1139](https://github.com/UC-Davis-molecular-computing/scadnano/issues/1139) from UC-Davis-molecular-computing/dependabot/npm_and_yarn/standalone/dev/electron-44.0.0 (David Doty)
- 5d5135fc: Merge pull request [#1138](https://github.com/UC-Davis-molecular-computing/scadnano/issues/1138) from UC-Davis-molecular-computing/dependabot/pub/dev/melos-8.6.0 (David Doty)
- 51a16f5f: Merge pull request [#1137](https://github.com/UC-Davis-molecular-computing/scadnano/issues/1137) from UC-Davis-molecular-computing/dependabot/npm_and_yarn/standalone/fast-uri-3.1.7 (David Doty)
- e486bd64: Merge remote-tracking branch 'origin/dev' into tmp-fix-1137 (David Doty)
- 3031d93d: Bump electron from 43.2.0 to 44.0.0 in /standalone (dependabot[bot])
- 6f0b4f56: Bump melos from 8.2.2 to 8.6.0 (dependabot[bot])
- e69c1f8a: Update action.yml (David Doty)
- e4b8935a: Bump fast-uri from 3.1.5 to 3.1.7 in /standalone (dependabot[bot])
- 7be92bfe: Merge pull request [#1127](https://github.com/UC-Davis-molecular-computing/scadnano/issues/1127) from UC-Davis-molecular-computing/dependabot/npm_and_yarn/standalone/dev/electron-forge/plugin-auto-unpack-natives-7.11.2 (David Doty)
- 29232993: Bump @electron-forge/plugin-auto-unpack-natives in /standalone (dependabot[bot])
- f60c3ad9: Merge pull request [#1128](https://github.com/UC-Davis-molecular-computing/scadnano/issues/1128) from UC-Davis-molecular-computing/dependabot/npm_and_yarn/standalone/dev/electron-forge/maker-zip-7.11.2 (David Doty)
- a3b08a95: Merge pull request [#1122](https://github.com/UC-Davis-molecular-computing/scadnano/issues/1122) from UC-Davis-molecular-computing/dependabot/npm_and_yarn/standalone/ip-address-10.4.0 (David Doty)
- 597831ff: Merge pull request [#1125](https://github.com/UC-Davis-molecular-computing/scadnano/issues/1125) from UC-Davis-molecular-computing/dependabot/npm_and_yarn/standalone/dev/electron-forge/plugin-fuses-7.11.2 (David Doty)
- 1e6d5f3c: Merge pull request [#1126](https://github.com/UC-Davis-molecular-computing/scadnano/issues/1126) from UC-Davis-molecular-computing/dependabot/npm_and_yarn/standalone/dev/electron-43.2.0 (David Doty)
- 69d5cc63: Bump @electron-forge/maker-zip from 7.8.0 to 7.11.2 in /standalone (dependabot[bot])
- 0fdc376f: Bump electron from 39.8.10 to 43.2.0 in /standalone (dependabot[bot])
- ba9d1c32: Bump @electron-forge/plugin-fuses from 7.8.0 to 7.11.2 in /standalone (dependabot[bot])
- 65c22baf: Merge pull request [#1124](https://github.com/UC-Davis-molecular-computing/scadnano/issues/1124) from UC-Davis-molecular-computing/1123-replace-unmaintained-packagednd-with-a-small-native-pointer-events-drag-handler (David Doty)
- ae0d8cfb: formatting (David Doty)
- 7b9ada74: fixes [#1123](https://github.com/UC-Davis-molecular-computing/scadnano/issues/1123) replace unmaintained package dnd (David Doty)
- 4db77dd0: cleaned up a few dart:html refs (David Doty)
- eb0fa33c: Update PACKAGE_WEB_MIGRATION.md (David Doty)
- e7f24700: removed dead imports (David Doty)
- 92f550a2: Bump ip-address from 10.2.0 to 10.4.0 in /standalone (dependabot[bot])
- e4619efa: raised some package lower bounds (David Doty)



[Changes][v0.22.0]


<a id="v0.21.2"></a>
## [v0.21.2](https://github.com/UC-Davis-molecular-computing/scadnano/releases/tag/v0.21.2) - 2026-08-03

Minor updates of some package versions.

## Commits

- 89407e98: Merge pull request [#1121](https://github.com/UC-Davis-molecular-computing/scadnano/issues/1121) from UC-Davis-molecular-computing/dev (David Doty)
- e0959654: Merge branch 'dev' of https://github.com/UC-Davis-molecular-computing/scadnano into dev (David Doty)
- 2a1669ff: bumped version (David Doty)
- 585a72e1: Merge pull request [#1120](https://github.com/UC-Davis-molecular-computing/scadnano/issues/1120) from UC-Davis-molecular-computing/dependabot/npm_and_yarn/standalone/multi-39e388854b (David Doty)
- d6ed820e: Merge pull request [#1119](https://github.com/UC-Davis-molecular-computing/scadnano/issues/1119) from UC-Davis-molecular-computing/dependabot/npm_and_yarn/standalone/multi-1eabd13797 (David Doty)
- 03685f2c: Merge pull request [#1118](https://github.com/UC-Davis-molecular-computing/scadnano/issues/1118) from UC-Davis-molecular-computing/dependabot/npm_and_yarn/standalone/lodash-4.18.1 (David Doty)
- 976422f0: Bump app-builder-lib and electron-builder in /standalone (dependabot[bot])
- 2e98e073: Bump builder-util-runtime and electron-builder in /standalone (dependabot[bot])
- 83a37f42: Bump lodash from 4.17.21 to 4.18.1 in /standalone (dependabot[bot])


[Changes][v0.21.2]


<a id="v0.21.1"></a>
## [v0.21.1](https://github.com/UC-Davis-molecular-computing/scadnano/releases/tag/v0.21.1) - 2026-08-03

Mostly internal updates that should not affect users; one exception is dropping support for MacOS 11 for the local/offline executable.

## Commits

- 186b6fac: Merge pull request [#1117](https://github.com/UC-Davis-molecular-computing/scadnano/issues/1117) from UC-Davis-molecular-computing/dev (David Doty)
- b28ecea3: bumped version (David Doty)
- 1b3099d3: Merge pull request [#1115](https://github.com/UC-Davis-molecular-computing/scadnano/issues/1115) from UC-Davis-molecular-computing/bump-electron-39 (David Doty)
- 01088384: bump electron from 35.1.3 to 39.8.x in standalone (David Doty)
- 520f2d3a: Merge pull request [#1090](https://github.com/UC-Davis-molecular-computing/scadnano/issues/1090) from UC-Davis-molecular-computing/dependabot/pub/dev/test-1.31.1 (David Doty)
- bd802579: Merge pull request [#1113](https://github.com/UC-Davis-molecular-computing/scadnano/issues/1113) from UC-Davis-molecular-computing/1104-fix-local-webdev-serve-broken-by-build_daemon-413-moving-the-daemon-port-file (David Doty)
- 4c8bf822: CONTRIBUTING: state current practice only, without the history (David Doty)
- a0a629d6: CONTRIBUTING: full pass for today's toolchain changes (David Doty)
- b695e28a: reformat for the Dart 3.11 language version (David Doty)
- 542fefd3: run webdev from the project instead of activating it globally (David Doty)
- 2e8acf68: merge dev (David Doty)
- 1343cfad: remove --delete-conflicting-outputs, which build_runner no longer accepts (David Doty)
- 0b8547e2: fixes [#1104](https://github.com/UC-Davis-molecular-computing/scadnano/issues/1104): raise the Dart floor to 3.11 so build_daemon matches webdev (David Doty)
- e2abd32b: Merge pull request [#1107](https://github.com/UC-Davis-molecular-computing/scadnano/issues/1107) from UC-Davis-molecular-computing/dependabot/npm_and_yarn/standalone/dev/electron/fuses-2.1.3 (David Doty)
- d0181a04: Merge pull request [#1108](https://github.com/UC-Davis-molecular-computing/scadnano/issues/1108) from UC-Davis-molecular-computing/dependabot/npm_and_yarn/standalone/dev/electron-forge/cli-7.11.2 (David Doty)
- cebdfa7c: Bump @electron-forge/cli from 7.8.0 to 7.11.2 in /standalone (dependabot[bot])
- 5a3d1267: Merge pull request [#1106](https://github.com/UC-Davis-molecular-computing/scadnano/issues/1106) from UC-Davis-molecular-computing/dependabot/npm_and_yarn/standalone/dev/electron-forge/maker-deb-7.11.2 (David Doty)
- 0bc49daa: Bump @electron-forge/maker-deb from 7.8.0 to 7.11.2 in /standalone (dependabot[bot])
- c8603b33: Merge pull request [#1109](https://github.com/UC-Davis-molecular-computing/scadnano/issues/1109) from UC-Davis-molecular-computing/dependabot/npm_and_yarn/standalone/dev/electron-forge/maker-rpm-7.11.2 (David Doty)
- caa448e7: Bump @electron-forge/maker-rpm from 7.8.0 to 7.11.2 in /standalone (dependabot[bot])
- 553a198a: Merge pull request [#1111](https://github.com/UC-Davis-molecular-computing/scadnano/issues/1111) from UC-Davis-molecular-computing/dependabot/npm_and_yarn/standalone/dev/electron-forge/maker-squirrel-7.11.2 (David Doty)
- b5074f85: Merge pull request [#1087](https://github.com/UC-Davis-molecular-computing/scadnano/issues/1087) from UC-Davis-molecular-computing/dependabot/npm_and_yarn/standalone/xmldom/xmldom-0.8.13 (David Doty)
- 37fa340f: Merge pull request [#1101](https://github.com/UC-Davis-molecular-computing/scadnano/issues/1101) from UC-Davis-molecular-computing/dependabot/npm_and_yarn/standalone/js-yaml-4.3.0 (David Doty)
- 4ab210ef: Merge pull request [#1094](https://github.com/UC-Davis-molecular-computing/scadnano/issues/1094) from UC-Davis-molecular-computing/dependabot/npm_and_yarn/standalone/multi-8b8c83898a (David Doty)
- 31326989: Merge pull request [#1099](https://github.com/UC-Davis-molecular-computing/scadnano/issues/1099) from UC-Davis-molecular-computing/dependabot/npm_and_yarn/standalone/tmp-0.2.6 (David Doty)
- df1c4c63: Merge pull request [#1100](https://github.com/UC-Davis-molecular-computing/scadnano/issues/1100) from UC-Davis-molecular-computing/dependabot/npm_and_yarn/standalone/form-data-4.0.6 (David Doty)
- 3bbdce2b: Merge pull request [#1098](https://github.com/UC-Davis-molecular-computing/scadnano/issues/1098) from UC-Davis-molecular-computing/dependabot/npm_and_yarn/standalone/tootallnate/once-2.0.1 (David Doty)
- ab7d7d4f: Merge pull request [#1110](https://github.com/UC-Davis-molecular-computing/scadnano/issues/1110) from UC-Davis-molecular-computing/dependabot/pub/dev/melos-8.2.2 (David Doty)
- ca1ac07f: Bump melos from 7.5.1 to 8.2.2 (dependabot[bot])
- 96449a7e: Merge pull request [#1112](https://github.com/UC-Davis-molecular-computing/scadnano/issues/1112) from UC-Davis-molecular-computing/dependabot/pub/dev/build_web_compilers-4.8.0 (David Doty)
- 99b6b8ff: Bump build_web_compilers from 4.4.17 to 4.8.0 (dependabot[bot])
- cad47883: Merge pull request [#1096](https://github.com/UC-Davis-molecular-computing/scadnano/issues/1096) from UC-Davis-molecular-computing/dependabot/pub/dev/build_runner-2.15.0 (David Doty)
- 31c82987: stop building the throwaway universal Windows executable (David Doty)
- 5be5da24: Bump @electron-forge/maker-squirrel from 7.8.0 to 7.11.2 in /standalone (dependabot[bot])
- 63c9289c: Bump @electron/fuses from 1.8.0 to 2.1.3 in /standalone (dependabot[bot])
- 6c3a049e: Bump js-yaml from 4.1.1 to 4.3.0 in /standalone (dependabot[bot])
- 7a047348: Bump form-data from 4.0.5 to 4.0.6 in /standalone (dependabot[bot])
- f597091e: Bump tmp from 0.2.3 to 0.2.6 in /standalone (dependabot[bot])
- c7a1326e: Bump @tootallnate/once from 2.0.0 to 2.0.1 in /standalone (dependabot[bot])
- 58bc5372: Bump build_runner from 2.13.1 to 2.15.0 (dependabot[bot])
- 43de903c: Bump ip-address and socks in /standalone (dependabot[bot])
- 5dfbdc07: Bump test from 1.31.0 to 1.31.1 (dependabot[bot])
- 54bd4463: Bump @xmldom/xmldom from 0.8.10 to 0.8.13 in /standalone (dependabot[bot])


[Changes][v0.21.1]


<a id="v0.21.0"></a>
## [v0.21.0](https://github.com/UC-Davis-molecular-computing/scadnano/releases/tag/v0.21.0) - 2026-08-02

Nothing affecting the app from a user's perspective, but handled issue [#1102](https://github.com/UC-Davis-molecular-computing/scadnano/issues/1102) for automating releases, and bumped version to 0.21.0 to match the equivalent Python package issue.

## Commits

- af6f2da5: Merge pull request [#1105](https://github.com/UC-Davis-molecular-computing/scadnano/issues/1105) from UC-Davis-molecular-computing/dev (David Doty)
- ae90377e: fix pushes to dev deploying nothing: never let version-guard be skipped (David Doty)
- 03a6ed34: fix the web app build: use build_runner directly instead of webdev (David Doty)
- 6826c1c5: Merge pull request [#1103](https://github.com/UC-Davis-molecular-computing/scadnano/issues/1103) from UC-Davis-molecular-computing/1102-replace-automated-release-action (David Doty)
- 7cfb2fc3: bumped version (David Doty)
- e18c32fe: update all third-party GitHub Actions to their latest versions (David Doty)
- b21645a4: minor fixes from review (David Doty)
- 65088ebd: Update changelog.yml (David Doty)
- d7c0d8e4: fixes [#1102](https://github.com/UC-Davis-molecular-computing/scadnano/issues/1102): replace automated release action (David Doty)
- d1e1bb5c: Update README.md (David Doty)
- 08012335: Update README.md (David Doty)
- e88c25fb: Update CONTRIBUTING.md (David Doty)
- 944da1cb: Update package.json (David Doty)
- 425941b2: bumped version (David Doty)


[Changes][v0.21.0]


<a id="v0.20.5"></a>
## [v0.20.5](https://github.com/UC-Davis-molecular-computing/scadnano/releases/tag/v0.20.5) - 2026-04-14

Updating how standalone binaries are built.

## What's Changed
* Dev by [@dave-doty](https://github.com/dave-doty) in [#1086](https://github.com/UC-Davis-molecular-computing/scadnano/pull/1086)


**Full Changelog**: https://github.com/UC-Davis-molecular-computing/scadnano/compare/v0.20.4...v0.20.5

[Changes][v0.20.5]


<a id="v0.20.4"></a>
## [v0.20.4](https://github.com/UC-Davis-molecular-computing/scadnano/releases/tag/v0.20.4) - 2026-04-14

Updating how standalone binaries are built.

## What's Changed
* 973 restructure code to reduce dependencies by [@dave-doty](https://github.com/dave-doty) in [#1078](https://github.com/UC-Davis-molecular-computing/scadnano/pull/1078)
* fixes [#952](https://github.com/UC-Davis-molecular-computing/scadnano/issues/952): display extensions while strand moving by [@dave-doty](https://github.com/dave-doty) in [#1080](https://github.com/UC-Davis-molecular-computing/scadnano/pull/1080)
* Fixes [#1081](https://github.com/UC-Davis-molecular-computing/scadnano/issues/1081) - Update Dart SDK and Standalone Actions by [@beanbeanjuice](https://github.com/beanbeanjuice) in [#1082](https://github.com/UC-Davis-molecular-computing/scadnano/pull/1082)
* Dev by [@dave-doty](https://github.com/dave-doty) in [#1083](https://github.com/UC-Davis-molecular-computing/scadnano/pull/1083)
* Dev by [@dave-doty](https://github.com/dave-doty) in [#1085](https://github.com/UC-Davis-molecular-computing/scadnano/pull/1085)


**Full Changelog**: https://github.com/UC-Davis-molecular-computing/scadnano/compare/v0.20.2...v0.20.4

[Changes][v0.20.4]


<a id="v0.20.2"></a>
## [v0.20.2](https://github.com/UC-Davis-molecular-computing/scadnano/releases/tag/v0.20.2) - 2026-04-07

# Release notes


## local desktop app

See [#956](https://github.com/UC-Davis-molecular-computing/scadnano/issues/956).

There is now a local desktop version of scadnano for running offline.

See the [README](standalone/README.md) for instructions on use.




## Display/export options helping for making figures

It is now possible to customize three ways Strands are displayed:

<img width="775" height="337" alt="image" src="https://github.com/user-attachments/assets/6ee9c69d-5076-43bf-a144-a268090fb4b8" />

This can be helpful for making figures if you wish to slightly modify how scadnano strands are displayed.

For similar reasons, there are now a few options to customize Export-->SVG of selected strands:

<img width="391" height="299" alt="image" src="https://github.com/user-attachments/assets/553c02e6-5651-438e-b1ca-5d2ce284546d" />

The option "export SVG text separately" is useful when importing into a drawing program such as Microsoft Powerpoint. Without that option, text such as DNA sequences are displayed in a single text box, whose displayed alignment may not match that of the SVG and make the DNA bases not have enough space between them for them to line up with the Helix offsets where they are. This option will export each as a separate text box to ensure each base is placed at the correct part of the domain. The other two options are simply to save time if you do not wish to show the 5' rounded square that scadnano. (You can also leave off the 3' arrowhead triangle, though I personally would recommend always visually indicating the 3' end somehow.)


## Convert extensions to domains

See [#1032](https://github.com/UC-Davis-molecular-computing/scadnano/issues/1032).

There's no concept in scadnano of an extension "bound" to another extension or domain. Extensions and loopouts are always single-stranded. This will remain the case, since it is a fundamental part of the scadnano data model, and I have not found a better way to think about two substrands being bound other than by having them be domains that occupy the same helix.

However, many projects use extensions to represent domains that are in fact intended to be bound to other domains. The extensions may provide a quick way to set up and describe a design, but then later one may wish to represent that they are bound (i.e., are double-stranded domains, not single-stranded extensions). To aid in converting such extensions to domains in the web interface, there is now a right-click menu item that allows one to convert extensions to domains.

Right-click any extension to access the new context menu option.

### Usage

**Selection Rules**: The conversion option works with 1 or 2 extensions:
- **No selection, or 1 selected and clicked extension**: Converts just the clicked extension to a forward domain on a new helix
- **2 selected extensions**: Converts both extensions to overlapping bound domains (one forward, one reverse) on a shared new helix  
- **3+ selected extensions**: The option is disabled

One extension, before

<img width="1158" height="439" alt="Image" src="https://github.com/user-attachments/assets/1df2485a-ae44-4a8b-b3fe-31b10c516010" />

after:

<img width="1154" height="453" alt="Image" src="https://github.com/user-attachments/assets/4a9d7def-76d9-4abb-b011-7adc37efd31f" />

Two extensions, before:

<img width="1218" height="422" alt="Image" src="https://github.com/user-attachments/assets/89702310-fcc6-4647-ad77-a3f3f23dfab8" />

after:

<img width="1314" height="542" alt="Image" src="https://github.com/user-attachments/assets/bbf414be-32ca-4468-8afa-b9e45e84aac2" />

### Positioning

The new helix will be positioned close to where the original extension was displayed, maintaining the same visual angle and connection point. The helix is sized to accommodate the extension length(s) - for two extensions, the helix length will be the maximum of the two extension lengths.

If two extensions are selected, only the clicked one influences how the new helix is drawn, the only exception being that the new helix will have "length" (`max_offset`) equal to the maximum length of the two extensions, i.e., just wide enough for each of them.

### New Helix Groups

**Important**: Each new helix is created in its own helix group with an automatically generated name (e.g., "group_5"). If you need to modify the positioning, rotation, or other properties of the new helix, you can access these groups through the side view panel. Users who primarily work with the default helix group may not be familiar with this - the new groups will appear in the side view's helix groups section and can be moved, rotated, or otherwise modified independently from your main design.

Note that because of the crazy angles the new helix groups take on, you may wish to hide helix circles sometimes:

<img width="759" height="390" alt="Image" src="https://github.com/user-attachments/assets/dc0b6402-37f8-4e40-a49b-36fcd9a12d55" />

## Commits
- 60882ee: bumped version (David Doty) [#1071](https://github.com/UC-Davis-molecular-computing/scadnano/pull/1071)
- b141514: fixes [#1032](https://github.com/UC-Davis-molecular-computing/scadnano/issues/1032): convert extensions to domains (David Doty) [#1033](https://github.com/UC-Davis-molecular-computing/scadnano/pull/1033)
- c931027: formatting (David Doty) [#1033](https://github.com/UC-Davis-molecular-computing/scadnano/pull/1033)
- 3ec18ae: fixes [#1034](https://github.com/UC-Davis-molecular-computing/scadnano/issues/1034): make warning about unassigned DNA optional when oxView view is open, and prevent when closed (David Doty) [#1035](https://github.com/UC-Davis-molecular-computing/scadnano/pull/1035)
- 0f752c8: dart format (David Doty) [#1035](https://github.com/UC-Davis-molecular-computing/scadnano/pull/1035)
- 6d8ec2f: updated packages to allow upgrading to Dart 3.9 (David Doty) [#1071](https://github.com/UC-Davis-molecular-computing/scadnano/pull/1071)
- f4a302c: Merge branch 'dev' of https://github.com/UC-Davis-molecular-computing/scadnano into dev (David Doty) [#1071](https://github.com/UC-Davis-molecular-computing/scadnano/pull/1071)
- 2f90bfb: changed name of some warning menu items (David Doty) [#1071](https://github.com/UC-Davis-molecular-computing/scadnano/pull/1071)
- e302b9c: updated dependencies to latest allowed transitively by OverReact (David Doty) [#1071](https://github.com/UC-Davis-molecular-computing/scadnano/pull/1071)
- ac98e90: put test_html_builder back in since it is required for some React component unit tests, and downgraded versions of other packages to make it happy (David Doty) [#1071](https://github.com/UC-Davis-molecular-computing/scadnano/pull/1071)
- 26ce0a8: updated github actions to Dart 3.9 (David Doty) [#1071](https://github.com/UC-Davis-molecular-computing/scadnano/pull/1071)
- 2b454e5: fixes [#1037](https://github.com/UC-Davis-molecular-computing/scadnano/issues/1037): fix bug with copy paste strand with modifications (David Doty) [#1038](https://github.com/UC-Davis-molecular-computing/scadnano/pull/1038)
- 679fa0d: formatting (David Doty) [#1038](https://github.com/UC-Davis-molecular-computing/scadnano/pull/1038)
- 01e984e: fix bug with switching edit modes (David Doty) [#1038](https://github.com/UC-Davis-molecular-computing/scadnano/pull/1038)
- 694ab2e: minor (David Doty) [#1071](https://github.com/UC-Davis-molecular-computing/scadnano/pull/1071)
- cf7e294: Fixes [#956](https://github.com/UC-Davis-molecular-computing/scadnano/issues/956) - Add Local scadnano Executable and GitHub Workflows ([#1028](https://github.com/UC-Davis-molecular-computing/scadnano/issues/1028)) (William) [#1028](https://github.com/UC-Davis-molecular-computing/scadnano/pull/1028)
- d93cf7f: fixed export bug that put DNA sequences behind mismatch warning stars (David Doty) [#1071](https://github.com/UC-Davis-molecular-computing/scadnano/pull/1071)
- fd5c3ca: minor bug fix (David Doty) [#1071](https://github.com/UC-Davis-molecular-computing/scadnano/pull/1071)
- 0300414: added existing domain name (if it exists) as default value when setting domain name (David Doty) [#1071](https://github.com/UC-Davis-molecular-computing/scadnano/pull/1071)
- c4fa65a: minor (David Doty) [#1071](https://github.com/UC-Davis-molecular-computing/scadnano/pull/1071)
- 6c788cb: Update CONTRIBUTING.md (David Doty) [#1071](https://github.com/UC-Davis-molecular-computing/scadnano/pull/1071)
- 1735862: updated dependencies by dropping test_html_builder (David Doty) [#1071](https://github.com/UC-Davis-molecular-computing/scadnano/pull/1071)
- 2bbf3c3: added hover to domain name mismatch warning star to describe domains, as well as description of how domain name mismatch is defined, to both tooltip and menu enabling the warnings (David Doty) [#1071](https://github.com/UC-Davis-molecular-computing/scadnano/pull/1071)
- b79bdba: Update design_main_warning_star.dart (David Doty) [#1071](https://github.com/UC-Davis-molecular-computing/scadnano/pull/1071)
- 329d6fd: Fixes [#559](https://github.com/UC-Davis-molecular-computing/scadnano/issues/559) - Add Autostaple Algorithm ([#1062](https://github.com/UC-Davis-molecular-computing/scadnano/issues/1062)) (beanbeanjuice) [#1062](https://github.com/UC-Davis-molecular-computing/scadnano/pull/1062)
- 0a4e20c: fixes [#1060](https://github.com/UC-Davis-molecular-computing/scadnano/issues/1060): domain name mismatch warning stars shown in incorrect position (David Doty) [#1071](https://github.com/UC-Davis-molecular-computing/scadnano/pull/1071)
- 91a8c52: added option to suppress confirmation popup about replacing design on drag-and-drop (David Doty) [#1071](https://github.com/UC-Davis-molecular-computing/scadnano/pull/1071)
- 9140786: fixed bug that crashed when importing legacy .sc files with non-String labels (David Doty) [#1071](https://github.com/UC-Davis-molecular-computing/scadnano/pull/1071)
- 79b8cc7: Create windows.code-workspace (David Doty) [#1071](https://github.com/UC-Davis-molecular-computing/scadnano/pull/1071)
- 54ca858: Update scadnano-styles.css (David Doty) [#1071](https://github.com/UC-Davis-molecular-computing/scadnano/pull/1071)
- f8bc5b2: added ability to control strand stroke width and crossover opacity, and to suppress 5' and 3' ends from SVG export (David Doty) [#1071](https://github.com/UC-Davis-molecular-computing/scadnano/pull/1071)
- 9af4652: Update scadnano-styles.css (David Doty) [#1071](https://github.com/UC-Davis-molecular-computing/scadnano/pull/1071)
- 88852bb: fixed bug with exporting base pair lines to SVG in translated or rotated helix groups (David Doty) [#1071](https://github.com/UC-Davis-molecular-computing/scadnano/pull/1071)
- 016b568: Update pubspec.lock (David Doty) [#1070](https://github.com/UC-Davis-molecular-computing/scadnano/pull/1070)
- 445f68b: fixes [#1055](https://github.com/UC-Davis-molecular-computing/scadnano/issues/1055): context menu does not always appear on right-click after moving strand (David Doty) [#1070](https://github.com/UC-Davis-molecular-computing/scadnano/pull/1070)
- a1c6883: formatting (David Doty) [#1070](https://github.com/UC-Davis-molecular-computing/scadnano/pull/1070)
- 6347e60: Update CONTRIBUTING.md (David Doty) [#1071](https://github.com/UC-Davis-molecular-computing/scadnano/pull/1071)
- 0c5372a: Update menu.dart (David Doty) [#1071](https://github.com/UC-Davis-molecular-computing/scadnano/pull/1071)

[Changes][v0.20.2]


<a id="v0.20.0"></a>
## [v0.20.0](https://github.com/UC-Davis-molecular-computing/scadnano/releases/tag/v0.20.0) - 2025-03-25

# Release notes
Some bug fixes and issues below. The Python package had breaking changes, hence the change from 0.19.x to 0.20.0.

## Keyboard shortcuts for selection modes
There are now keyboard shortcuts for selection modes. Hover the cursor over each button to see the keyboard shortcut:

<img width="354" alt="image" src="https://github.com/user-attachments/assets/ede19beb-ce28-4b4a-baa9-15becc4afba9" />


## HelixGroups custom geometry
See also [#306 (comment)](https://github.com/UC-Davis-molecular-computing/scadnano-python-package/issues/306#issuecomment-2365336899).

The Design has "geometry" parameters that can be set to control things such as rise per base pair, via Edit --> Set geometric parameters:

![image](https://github.com/user-attachments/assets/67d1a2a7-cd81-45f7-b3de-5b82c6c5d442)

It is now possible to set custom geometric parameters for individual Helix groups:

![image](https://github.com/user-attachments/assets/87df50c7-cd11-485b-bc0d-7acdc53b4f99)

For example, here are two helices in different groups, the top (helix 0) with the standard 10.5 base pairs per turn and the bottom (helix 1) with the 18 base pairs per turn of [PNA](https://en.wikipedia.org/wiki/Peptide_nucleic_acid), visualized here in the [oxView window](https://github.com/UC-Davis-molecular-computing/scadnano/releases/tag/v0.19.4):

![image](https://github.com/user-attachments/assets/a07bed42-d658-424b-849e-86d64e02bba8)



## Commits
- f6fe65e: bumped version (David Doty) [#1021](https://github.com/UC-Davis-molecular-computing/scadnano/pull/1021)
- 1fe7ed9: updated dart min sdk to 2.13 to turn on null safety for project and added `// @dart=2.9` to all dart files to turn it off for now for individual files (David Doty) [#989](https://github.com/UC-Davis-molecular-computing/scadnano/pull/989)
- 3ae7e22: fixed null safety in two tests (David Doty) [#989](https://github.com/UC-Davis-molecular-computing/scadnano/pull/989)
- 70148c9: added some null safety to state/context_menu.dart but commented it out (David Doty) [#989](https://github.com/UC-Davis-molecular-computing/scadnano/pull/989)
- 8a88011: updated packages in prep for migration to null safety (David Doty) [#989](https://github.com/UC-Davis-molecular-computing/scadnano/pull/989)
- f0fe1f4: fix String to Uri conversion errors (David Doty) [#989](https://github.com/UC-Davis-molecular-computing/scadnano/pull/989)
- 4375f75: added 2.9 constraint to some tests (David Doty) [#989](https://github.com/UC-Davis-molecular-computing/scadnano/pull/989)
- 9c34373: Update actions.dart (David Doty) [#989](https://github.com/UC-Davis-molecular-computing/scadnano/pull/989)
- c9b03ff: first few null safety fixes (David Doty) [#989](https://github.com/UC-Davis-molecular-computing/scadnano/pull/989)
- 726b8c7: made actions.dart null-safe (David Doty) [#989](https://github.com/UC-Davis-molecular-computing/scadnano/pull/989)
- c0ae8ef: migrated to null safety all middleware, actions, and files in root of lib/src; now need to handle reducers, state, and view (David Doty) [#989](https://github.com/UC-Davis-molecular-computing/scadnano/pull/989)
- ce3a0f3: Update app_state.dart (David Doty) [#989](https://github.com/UC-Davis-molecular-computing/scadnano/pull/989)
- 69777a0: Update app_state.dart (David Doty) [#989](https://github.com/UC-Davis-molecular-computing/scadnano/pull/989)
- 8e93f21: Update menu.dart (David Doty) [#989](https://github.com/UC-Davis-molecular-computing/scadnano/pull/989)
- b3fb06c: fixed pane width calculations (David Doty) [#989](https://github.com/UC-Davis-molecular-computing/scadnano/pull/989)
- 69d1e09: refactored some oxView code (David Doty) [#989](https://github.com/UC-Davis-molecular-computing/scadnano/pull/989)
- 0b1073a: fixedd bug with throttled actions where I was too aggressive in converting nullable ints to ints; need to be careful to check whether we actually allow some variables to be null on purpose (David Doty) [#989](https://github.com/UC-Davis-molecular-computing/scadnano/pull/989)
- fba24cb: Update CONTRIBUTING.md (David Doty) [#989](https://github.com/UC-Davis-molecular-computing/scadnano/pull/989)
- 1f6ce3a: migrated util.dart and everything in state to null safety. Remaining is reducers and view (in that order) (David Doty) [#989](https://github.com/UC-Davis-molecular-computing/scadnano/pull/989)
- 84284ff: migrated all reducers to null safety, now "just" the view remains (David Doty) [#989](https://github.com/UC-Davis-molecular-computing/scadnano/pull/989)
- 0f9b157: removed unnecessary casts (David Doty) [#989](https://github.com/UC-Davis-molecular-computing/scadnano/pull/989)
- fb1c7bb: Update app.dart (David Doty) [#989](https://github.com/UC-Davis-molecular-computing/scadnano/pull/989)
- 3e4eca3: migrated entire view directory to null-safety and scadnano.dart, so now whole scadnano package is null safe. only tests remain to migrate (David Doty) [#989](https://github.com/UC-Davis-molecular-computing/scadnano/pull/989)
- fcf40e5: migrated tests to null safety... DONE! (David Doty) [#989](https://github.com/UC-Davis-molecular-computing/scadnano/pull/989)
- 82b415d: ws (David Doty) [#989](https://github.com/UC-Davis-molecular-computing/scadnano/pull/989)
- a981249: closes [#419](https://github.com/UC-Davis-molecular-computing/scadnano/issues/419): migrate to dart null safety mode (David Doty) [#989](https://github.com/UC-Davis-molecular-computing/scadnano/pull/989)
- 187dbb2: updated dart CI to use version 2.19.6 (David Doty) [#989](https://github.com/UC-Davis-molecular-computing/scadnano/pull/989)
- 15e1da1: Update dart_formatting.yml (David Doty) [#989](https://github.com/UC-Davis-molecular-computing/scadnano/pull/989)
- b7809de: update github actions with dart pub instead of pub (David Doty) [#989](https://github.com/UC-Davis-molecular-computing/scadnano/pull/989)
- dc0d18c: formatting (David Doty) [#989](https://github.com/UC-Davis-molecular-computing/scadnano/pull/989)
- 3410d3b: update CI tests action to use dart instead of pub (David Doty) [#989](https://github.com/UC-Davis-molecular-computing/scadnano/pull/989)
- 8f28436: Update dart.yml (David Doty) [#989](https://github.com/UC-Davis-molecular-computing/scadnano/pull/989)
- 51f2a07: update gh-pages action dart version to 2.19.6 (David Doty) [#1021](https://github.com/UC-Davis-molecular-computing/scadnano/pull/1021)
- 358b234: Update gh-pages-dev.yml (David Doty) [#1021](https://github.com/UC-Davis-molecular-computing/scadnano/pull/1021)
- 235f81d: removed unnecessary middleware (David Doty) [#1021](https://github.com/UC-Davis-molecular-computing/scadnano/pull/1021)
- 635cb68: Update local_storage.dart (David Doty) [#1021](https://github.com/UC-Davis-molecular-computing/scadnano/pull/1021)
- 2453d53: Update app_state_reducer.dart (David Doty) [#1021](https://github.com/UC-Davis-molecular-computing/scadnano/pull/1021)
- d9f5847: cleanup (David Doty) [#1021](https://github.com/UC-Davis-molecular-computing/scadnano/pull/1021)
- 602ece7: cleanup (David Doty) [#1021](https://github.com/UC-Davis-molecular-computing/scadnano/pull/1021)
- 0cca26c: cleanup (David Doty) [#1021](https://github.com/UC-Davis-molecular-computing/scadnano/pull/1021)
- f8474e4: Update design_main_strand_dna_extension_end_moving.dart (David Doty) [#1021](https://github.com/UC-Davis-molecular-computing/scadnano/pull/1021)
- 666567c: Update menu_dropdown_right.dart (David Doty) [#1021](https://github.com/UC-Davis-molecular-computing/scadnano/pull/1021)
- 10cad76: cleanup (David Doty) [#1021](https://github.com/UC-Davis-molecular-computing/scadnano/pull/1021)
- 657f6c5: fixed bug in base pair calculation (David Doty) [#1021](https://github.com/UC-Davis-molecular-computing/scadnano/pull/1021)
- 6b77ed2: cleanup (David Doty) [#1021](https://github.com/UC-Davis-molecular-computing/scadnano/pull/1021)
- e49014f: removed dependence on deprecated XmlSerializer (David Doty) [#1021](https://github.com/UC-Davis-molecular-computing/scadnano/pull/1021)
- daab310: Update menu_form_file.dart (David Doty) [#1021](https://github.com/UC-Davis-molecular-computing/scadnano/pull/1021)
- ece74bc: got rid of last Dart analyzer warnings (David Doty) [#1021](https://github.com/UC-Davis-molecular-computing/scadnano/pull/1021)
- a375ee2: fixes [#776](https://github.com/UC-Davis-molecular-computing/scadnano/issues/776) and [#841](https://github.com/UC-Davis-molecular-computing/scadnano/issues/841) (actually earlier commits did that but I forgot to add this to the commit message) (David Doty) [#1021](https://github.com/UC-Davis-molecular-computing/scadnano/pull/1021)
- 42eaeba: removed codemirror dependency (David Doty) [#1021](https://github.com/UC-Davis-molecular-computing/scadnano/pull/1021)
- 870e7bf: updated CONTRIBUTING with instructions for installing Dart 2.19.6 (David Doty) [#1021](https://github.com/UC-Davis-molecular-computing/scadnano/pull/1021)
- 6c3735c: made some pre-emptive changes preparing for Dart 3 rules (David Doty) [#1021](https://github.com/UC-Davis-molecular-computing/scadnano/pull/1021)
- aeec2f0: removed // [@dart](https://github.com/dart)=2.9 mistakenly left in web/main.dart, which was causing some null checks to be turned off when running the web server (David Doty) [#1021](https://github.com/UC-Davis-molecular-computing/scadnano/pull/1021)
- 18652f3: Update analysis_options.yaml (David Doty) [#1021](https://github.com/UC-Davis-molecular-computing/scadnano/pull/1021)
- d5521d9: Update CONTRIBUTING.md (David Doty) [#1021](https://github.com/UC-Davis-molecular-computing/scadnano/pull/1021)
- c51e9f1: Update design_main_strand.dart (David Doty) [#1021](https://github.com/UC-Davis-molecular-computing/scadnano/pull/1021)
- 995263b: added some tooltip help for assigning DNA sequences, and added two new custom scaffold sequences from Tilibit (David Doty) [#1021](https://github.com/UC-Davis-molecular-computing/scadnano/pull/1021)
- bdbec35: closes [#993](https://github.com/UC-Davis-molecular-computing/scadnano/issues/993) allow per-helix-group geometry (David Doty) [#995](https://github.com/UC-Davis-molecular-computing/scadnano/pull/995)
- 828833b: removed unnecessary setting of group geometry in GroupChange reducer (David Doty) [#995](https://github.com/UC-Davis-molecular-computing/scadnano/pull/995)
- 010be74: removed one helix.geometry ref (David Doty) [#995](https://github.com/UC-Davis-molecular-computing/scadnano/pull/995)
- 945ff2c: fixes [#992](https://github.com/UC-Davis-molecular-computing/scadnano/issues/992): adding keyboard shortcuts for select mode change (David Doty) [#994](https://github.com/UC-Davis-molecular-computing/scadnano/pull/994)
- 4ab4bdf: removed Helix.geometry field to avoid errors introduced by new HelixGroup.geometry optional field (David Doty) [#995](https://github.com/UC-Davis-molecular-computing/scadnano/pull/995)
- 588f0f9: fixed dna ends moving props geometry null bug (David Doty) [#995](https://github.com/UC-Davis-molecular-computing/scadnano/pull/995)
- a57e905: fixed bug where context menu appears under oxView separator slider (David Doty) [#995](https://github.com/UC-Davis-molecular-computing/scadnano/pull/995)
- db4de3e: formatting (David Doty) [#995](https://github.com/UC-Davis-molecular-computing/scadnano/pull/995)
- 9b0a234: Update README.md (David Doty) [#1021](https://github.com/UC-Davis-molecular-computing/scadnano/pull/1021)
- 2eae2dd: Update README.md (David Doty) [#1021](https://github.com/UC-Davis-molecular-computing/scadnano/pull/1021)
- a83de1a: fixes [#996](https://github.com/UC-Davis-molecular-computing/scadnano/issues/996): display backbone angle correctly when `Geometry.base_pairs_per_turn` is not 10.5 (David Doty) [#997](https://github.com/UC-Davis-molecular-computing/scadnano/pull/997)
- 796fc8d: fixed exception when cancelling dialog (David Doty) [#1021](https://github.com/UC-Davis-molecular-computing/scadnano/pull/1021)
- 6865786: fixed geometric parameters dialog that didn't let user type number (David Doty) [#1021](https://github.com/UC-Davis-molecular-computing/scadnano/pull/1021)
- abd1c56: closes [#985](https://github.com/UC-Davis-molecular-computing/scadnano/issues/985): fix React unique key bug in Edit menu (David Doty) [#1021](https://github.com/UC-Davis-molecular-computing/scadnano/pull/1021)
- 9f82fde: Update menu.dart (David Doty) [#1021](https://github.com/UC-Davis-molecular-computing/scadnano/pull/1021)
- ba14bf0: fixed bug in oxView/oxDNA export when helix groups have non-zero rotation and translation (David Doty) [#1021](https://github.com/UC-Davis-molecular-computing/scadnano/pull/1021)
- 78f57e2: added warning if exporting strands without DNA assigned in oxView/oxDNA (David Doty) [#1021](https://github.com/UC-Davis-molecular-computing/scadnano/pull/1021)
- b2adb08: Fixed 998 - Boolean Logic Error (William Orlopp) [#1006](https://github.com/UC-Davis-molecular-computing/scadnano/pull/1006)
- 50105ee: Fixed 999 - Right justified input fields in dialog (William Orlopp) [#1007](https://github.com/UC-Davis-molecular-computing/scadnano/pull/1007)
- 338a9ca: Fixed Layout for Dialogs with Inputs (William Orlopp) [#1007](https://github.com/UC-Davis-molecular-computing/scadnano/pull/1007)
- 38c4215: Added Arbitrary Gap of 10px to Dialog Input (William Orlopp) [#1007](https://github.com/UC-Davis-molecular-computing/scadnano/pull/1007)
- 5554be3: Made the Dialog Input Right-Justify Generalizable (William Orlopp) [#1007](https://github.com/UC-Davis-molecular-computing/scadnano/pull/1007)
- 23ad67e: Added Styles to Right-Justify Specific Fields (William Orlopp) [#1007](https://github.com/UC-Davis-molecular-computing/scadnano/pull/1007)
- d03a81b: Update export_cadnano_or_codenano_file.dart (David Doty) [#1021](https://github.com/UC-Davis-molecular-computing/scadnano/pull/1021)
- f2e9db8: fixes bug in checking for legal cadnano export (David Doty) [#1021](https://github.com/UC-Davis-molecular-computing/scadnano/pull/1021)
- af47af7: added ability to control whether base pair lines are exported for a selected strand when the other strand to which it is bound is not selected (David Doty) [#1021](https://github.com/UC-Davis-molecular-computing/scadnano/pull/1021)
- 35b9a9b: Updated Dependencies for Dart 3 Upgrade (William Orlopp) [#1010](https://github.com/UC-Davis-molecular-computing/scadnano/pull/1010)
- 90240ff: updated custom json serialization not to subclass JsonEncoder since it is final in Dart 3 (David Doty) [#1021](https://github.com/UC-Davis-molecular-computing/scadnano/pull/1021)
- b350bab: fixed bug in paranemic crossover test case (David Doty) [#1021](https://github.com/UC-Davis-molecular-computing/scadnano/pull/1021)
- 8cf86d8: attempt to fix cadnano export bug (still not fixed) (David Doty) [#1021](https://github.com/UC-Davis-molecular-computing/scadnano/pull/1021)
- 157ef7b: Updated Dependencies to Dart 3 (William Orlopp) [#1010](https://github.com/UC-Davis-molecular-computing/scadnano/pull/1010)
- f61dadc: Reverted JSON Serializable to Dev Branch (William Orlopp) [#1010](https://github.com/UC-Davis-molecular-computing/scadnano/pull/1010)
- 63ad2b0: fixes [#1004](https://github.com/UC-Davis-molecular-computing/scadnano/issues/1004): import (previously exported) cadnano design with paranemic crossover (Dave Doty) [#1010](https://github.com/UC-Davis-molecular-computing/scadnano/pull/1010)
- 6621d14: Merge branch 'dev' into 990-upgrade-to-dart-3 (William) [#1010](https://github.com/UC-Davis-molecular-computing/scadnano/pull/1010)
- e9ecad8: Updated Dart CI for Dart v3 (William Orlopp) [#1010](https://github.com/UC-Davis-molecular-computing/scadnano/pull/1010)
- a0f2ca8: Updated Dart CI and Dart Formatting GitHub Actions (William Orlopp) [#1010](https://github.com/UC-Davis-molecular-computing/scadnano/pull/1010)
- 9af449a: Reverted to Old GitHub Workflow (William Orlopp) [#1010](https://github.com/UC-Davis-molecular-computing/scadnano/pull/1010)
- 6cb2eb4: Updated Dependencies (William Orlopp) [#1010](https://github.com/UC-Davis-molecular-computing/scadnano/pull/1010)
- 6072842: Changed Old Dart in Documentation (William Orlopp) [#1010](https://github.com/UC-Davis-molecular-computing/scadnano/pull/1010)
- 274418f: Formatted reducer_test.dart (William Orlopp) [#1010](https://github.com/UC-Davis-molecular-computing/scadnano/pull/1010)
- 92cd061: changed dart sdk lower bound to 3.5 so we can use syntactic features from that version (David Doty) [#1021](https://github.com/UC-Davis-molecular-computing/scadnano/pull/1021)
- 7f16b38: Update pubspec.lock (David Doty) [#1021](https://github.com/UC-Davis-molecular-computing/scadnano/pull/1021)
- 8f420ea: default extension location fixed (mongbean) [#1014](https://github.com/UC-Davis-molecular-computing/scadnano/pull/1014)
- 20be95d: added detail to error message to encourage bug reports to include necessary detail (David Doty) [#1021](https://github.com/UC-Davis-molecular-computing/scadnano/pull/1021)
- dfebfda: changed type to modification_type and passes a boolean instead of a ModificationType (mongbean) [#1014](https://github.com/UC-Davis-molecular-computing/scadnano/pull/1014)
- d45b029: Update README.md (David Doty) [#1021](https://github.com/UC-Davis-molecular-computing/scadnano/pull/1021)
- 95f05ca: bumped version (David Doty) [#1021](https://github.com/UC-Davis-molecular-computing/scadnano/pull/1021)

[Changes][v0.20.0]


<a id="v0.19.4"></a>
## [v0.19.4](https://github.com/UC-Davis-molecular-computing/scadnano/releases/tag/v0.19.4) - 2024-09-06

# Release notes
## Embed oxView
You can now embed an [oxView](https://sulcgroup.github.io/oxdna-viewer/) window in scadnano that will show the current scadnano design. It exports the current design the same as clicking Export-->oxDNA and dragging the .dat and .top files it generates. (Soon we will support the oxView format directly being shown, which preserves colors and base pairs.)

Click on View-->Show oxView:

![image](https://github.com/user-attachments/assets/94bae5ff-d88e-42dd-91a1-d3942d2bb025)

and a window will appear on the right side:

![image](https://github.com/user-attachments/assets/8db434e1-c63f-47e9-9e09-7380e5a43e5e)

Things are a bit buggy right now, for instance if the focus is on the oxView part of the window, then keyboard shortcuts for scadnano will not be recognized (and may be interpreted by oxView instead, e.g., the delete key and undo keyboard shortcuts will be interpreted by oxView). Oddly, clicking on the design/main view, it will not restore the focus, but clicking on the gray background of the menu or slider bars will restore focus to scadnano. 

In the future some more features may be added. Currently this is a read-only view; any edits to the structure in oxView are not updated in scadnano and will be lost when the scadnano design changes. One useful feature is to right click on a base and select "focus in oxview":

![image](https://github.com/user-attachments/assets/4e47e04e-5e09-45e5-98f9-57b02c5f2be2)

Which will zoom in on and select that base in oxView:

![image](https://github.com/user-attachments/assets/76f719bd-c54d-43c8-936a-3d777f8f3877)

If you want to do more sophisticated things in oxView, click on the oxView 
window and press `M`, and the full oxView menu will appear:

![image](https://github.com/user-attachments/assets/d191cbf4-42df-4ede-bb55-080e0cea3cf7)

However, recall that any changes made in this way will be lost upon editing the scadnano design. To make permanent changes it is better to export to oxView via the Export menu and then load that design in a separate oxView page.

 

## Commits
- ef386b1: bumped version (David Doty) [#982](https://github.com/UC-Davis-molecular-computing/scadnano/pull/982)
- 94b387b: Update design_main_dna_sequence.dart (David Doty) [#982](https://github.com/UC-Davis-molecular-computing/scadnano/pull/982)
- efab26b: removed .DS_Store and added to .gitignore (David Doty) [#982](https://github.com/UC-Davis-molecular-computing/scadnano/pull/982)
- e073989: Update CONTRIBUTING.md (David Doty) [#982](https://github.com/UC-Davis-molecular-computing/scadnano/pull/982)
- ac3b6f5: Update CONTRIBUTING.md (David Doty) [#982](https://github.com/UC-Davis-molecular-computing/scadnano/pull/982)
- 18474aa: Update CONTRIBUTING.md (David Doty) [#982](https://github.com/UC-Davis-molecular-computing/scadnano/pull/982)
- 1e25c86: added some hints for webdev errors (David Doty) [#982](https://github.com/UC-Davis-molecular-computing/scadnano/pull/982)
- 39fba78: Update CONTRIBUTING.md (David Doty) [#982](https://github.com/UC-Davis-molecular-computing/scadnano/pull/982)
- 6795ce7: replaced quadratic base-pair calculation in oxview export with linear-time search (David Doty) [#982](https://github.com/UC-Davis-molecular-computing/scadnano/pull/982)
- 6e535d2: fixed bug in loading design with invalid JSON syntax (David Doty) [#982](https://github.com/UC-Davis-molecular-computing/scadnano/pull/982)
- bb5097d: Update CONTRIBUTING.md (David Doty) [#982](https://github.com/UC-Davis-molecular-computing/scadnano/pull/982)
- eeb65d1: Update main.dart (David Doty) [#982](https://github.com/UC-Davis-molecular-computing/scadnano/pull/982)
- 3e75f1b: Create oxview_update_view.dart (David Doty) [#978](https://github.com/UC-Davis-molecular-computing/scadnano/pull/978)
- 1f47128: fixed middleware (David Doty) [#978](https://github.com/UC-Davis-molecular-computing/scadnano/pull/978)
- 2161d1b: added iframe to main page (David Doty) [#978](https://github.com/UC-Davis-molecular-computing/scadnano/pull/978)
- 5c82d20: using top and dat for now until we can fix the oxview iframe to accept .oxview files (David Doty) [#978](https://github.com/UC-Davis-molecular-computing/scadnano/pull/978)
- 561a762: fixed some styling of oxview and scadnano frames (David Doty) [#978](https://github.com/UC-Davis-molecular-computing/scadnano/pull/978)
- accf6c0: fixed bad ref to oxview frame id (David Doty) [#978](https://github.com/UC-Davis-molecular-computing/scadnano/pull/978)
- dbaec91: fixed slider separator for side pane and main pane; still can't get oxview and separator to display (David Doty) [#978](https://github.com/UC-Davis-molecular-computing/scadnano/pull/978)
- 05664b8: got oxview and separator to display; not loading design properly when show though (David Doty) [#978](https://github.com/UC-Davis-molecular-computing/scadnano/pull/978)
- 3e53221: cleaned up hover icon on separators after making them darker to distinguish from select modes (David Doty) [#978](https://github.com/UC-Davis-molecular-computing/scadnano/pull/978)
- 02aeef0: Update oxview.dart (David Doty) [#978](https://github.com/UC-Davis-molecular-computing/scadnano/pull/978)
- 58600d4: made oxview window full width in its container (David Doty) [#978](https://github.com/UC-Davis-molecular-computing/scadnano/pull/978)
- 35059e2: got hide/show oxview working almost (David Doty) [#978](https://github.com/UC-Davis-molecular-computing/scadnano/pull/978)
- f523e9d: fixed oxview display when showing/hiding the pane. Still need to fix when design changes while pane is open, to replace instead of adding to what was there (David Doty) [#978](https://github.com/UC-Davis-molecular-computing/scadnano/pull/978)
- 3ccbe96: fixed bug where oxview displayed on startup even if show oxview is false (David Doty) [#978](https://github.com/UC-Davis-molecular-computing/scadnano/pull/978)
- ad8e69b: added ability to focus on oxview base and fixed camera angles and reloading (David Doty) [#978](https://github.com/UC-Davis-molecular-computing/scadnano/pull/978)
- 5358919: formatted (David Doty) [#978](https://github.com/UC-Davis-molecular-computing/scadnano/pull/978)
- 740d359: Update design_main_strand.dart (David Doty) [#982](https://github.com/UC-Davis-molecular-computing/scadnano/pull/982)
- 2f0a36b: closes [#980](https://github.com/UC-Davis-molecular-computing/scadnano/issues/980): remove smart_dialog package dependency (David Doty) [#981](https://github.com/UC-Davis-molecular-computing/scadnano/pull/981)
- 132f191: formatting (David Doty) [#981](https://github.com/UC-Davis-molecular-computing/scadnano/pull/981)

[Changes][v0.19.4]


<a id="v0.19.3"></a>
## [v0.19.3](https://github.com/UC-Davis-molecular-computing/scadnano/releases/tag/v0.19.3) - 2024-07-24

Bug fixes and one new feature: helices can be growth dynamically while moving/pasting strands: [#579](https://github.com/UC-Davis-molecular-computing/scadnano/issues/579).



## Commits
- 910189c: Closes [#942](https://github.com/UC-Davis-molecular-computing/scadnano/issues/942) (RayBipse) [#970](https://github.com/UC-Davis-molecular-computing/scadnano/pull/970)
- 75baf80: bumped version (David Doty) [#976](https://github.com/UC-Davis-molecular-computing/scadnano/pull/976)
- d5ccc85: Update constants.dart (David Doty) [#976](https://github.com/UC-Davis-molecular-computing/scadnano/pull/976)
- fc56866: updated some pub package versions (David Doty) [#976](https://github.com/UC-Davis-molecular-computing/scadnano/pull/976)
- a7181b0: 579 grow helices dynamically as strands are drawn or pasted ([#967](https://github.com/UC-Davis-molecular-computing/scadnano/issues/967)) (Abhishek Gokhale) [#967](https://github.com/UC-Davis-molecular-computing/scadnano/pull/967)
- 9334aba: closes [#974](https://github.com/UC-Davis-molecular-computing/scadnano/issues/974) (rayzhuca) [#975](https://github.com/UC-Davis-molecular-computing/scadnano/pull/975)

[Changes][v0.19.3]


<a id="v0.19.2"></a>
## [v0.19.2](https://github.com/UC-Davis-molecular-computing/scadnano/releases/tag/v0.19.2) - 2024-03-28

# Release notes

Several bug fixes and a few new features:

## Export to oxView format
The scadnano web interface can now export to the [oxView format](https://github.com/sulcgroup/oxdna-viewer/blob/master/file-format.md), which (like oxDNA files) can be read the tool [oxView](https://sulcgroup.github.io/oxdna-viewer/).

It has been possible for a while to export to the oxDNA format, but this is nicer just for visualizing scadnano structures in oxView, because 

1. The oxDNA format has two files, whereas oxView has only one.
2. The oxView format includes some extra data such as which bases are paired, and what color strands are. This information is populated with the relevant scadnano data. Have the strands be the same color in each tool makes it easier to figure out which strand is which.

For example, this scadnano design:

![image](https://github.com/UC-Davis-molecular-computing/scadnano/assets/19274365/9ea59a72-8844-43f9-82d5-9040536e0a3d)

exports like this in oxView:

![image](https://github.com/UC-Davis-molecular-computing/scadnano/assets/19274365/ebc89773-dc05-464c-94b0-41a51dde1f0a)

In particular, this provides an immediate visual cue that the view angle in oxView is reversed in both horizontal and vertical directions from that of scadnano, since the purple staple in the bottom right of scadnano appears in the top left of oxView. Rotating it 180 degrees around the *y* (up-down) axis, and then rotating 180 degree around the *z* (left-right) axis, then the oxView orientation matches scadnano's:

![image](https://github.com/UC-Davis-molecular-computing/scadnano/assets/19274365/757bb573-884a-40fc-a3db-dfbd042db9f4)

This can also be checked with the axis arrows of oxView and scadnano, which match colors:

![image](https://github.com/UC-Davis-molecular-computing/scadnano/assets/19274365/3ca92c8c-77a5-467f-85ac-01146d153e72) ![image](https://github.com/UC-Davis-molecular-computing/scadnano/assets/19274365/a3fdc696-2c95-491a-ad5a-6707eca2ebcf)


## Sequences of selected strands are *not* exported
There was already a feature where only sequences of selected strands could be exported. Now it is possible to declare that exactly the *unselected* strands should be exported:

![image](https://github.com/UC-Davis-molecular-computing/scadnano/assets/19274365/b002d607-3a68-4fcf-a77f-7d63948dd3b2)



## Commits
- a071097: bumped version (David Doty) [#972](https://github.com/UC-Davis-molecular-computing/scadnano/pull/972)
- 58cd26e: added css class for darker stroke on crossovers within the same helix (David Doty) [#972](https://github.com/UC-Davis-molecular-computing/scadnano/pull/972)
- e487457: fixed batch remove label, remove name, set name (Raybipse) [#954](https://github.com/UC-Davis-molecular-computing/scadnano/pull/954)
- abcecd2: fixes [#953](https://github.com/UC-Davis-molecular-computing/scadnano/issues/953) (Raybipse) [#954](https://github.com/UC-Davis-molecular-computing/scadnano/pull/954)
- 22ae227: Fixed batch remove/set for extensions and loopouts (Raybipse) [#954](https://github.com/UC-Davis-molecular-computing/scadnano/pull/954)
- f72c32c: implemented logic for filtering connected base pairs (Raybipse) [#955](https://github.com/UC-Davis-molecular-computing/scadnano/pull/955)
- 8657d04: Fixed typo in action name for remove strand name (Raybipse) [#954](https://github.com/UC-Davis-molecular-computing/scadnano/pull/954)
- d291063: add menu option for retaining color on strand selection (Edwin Chang) [#957](https://github.com/UC-Davis-molecular-computing/scadnano/pull/957)
- 1471f3f: implemented logic for filtering connected base pairs (Raybipse) [#955](https://github.com/UC-Davis-molecular-computing/scadnano/pull/955)
- 17f944b: closes [#895](https://github.com/UC-Davis-molecular-computing/scadnano/issues/895) selected base pair lines is exported (Raybipse) [#955](https://github.com/UC-Davis-molecular-computing/scadnano/pull/955)
- 34ff35c: Rebased branch onto dev and  fixed minor bug (Raybipse) [#955](https://github.com/UC-Davis-molecular-computing/scadnano/pull/955)
- e438f97: Fixed copy image not displaying base lines (Raybipse) [#955](https://github.com/UC-Davis-molecular-computing/scadnano/pull/955)
- b3dd9c7: Changed to letterSpacing (Raybipse) [#963](https://github.com/UC-Davis-molecular-computing/scadnano/pull/963)
- 146a350: closes [#870](https://github.com/UC-Davis-molecular-computing/scadnano/issues/870): Feature request: selection preserves color (Edwin Chang) [#957](https://github.com/UC-Davis-molecular-computing/scadnano/pull/957)
- d68babc: reformat code (Edwin Chang) [#957](https://github.com/UC-Davis-molecular-computing/scadnano/pull/957)
- 94c0b0f: Refractored code for readability and consistency (RayBipse) [#955](https://github.com/UC-Davis-molecular-computing/scadnano/pull/955)
- 1a66286: Setup separate export setting (RayBipse) [#963](https://github.com/UC-Davis-molecular-computing/scadnano/pull/963)
- 692e01d: moved set separate text menu (RayBipse) [#963](https://github.com/UC-Davis-molecular-computing/scadnano/pull/963)
- a0d3ac2: Added separate text support (RayBipse) [#963](https://github.com/UC-Davis-molecular-computing/scadnano/pull/963)
- 5d4cc56: Merge branch 'dev' of https://github.com/UC-Davis-molecular-computing/scadnano into dev (RayBipse) [#955](https://github.com/UC-Davis-molecular-computing/scadnano/pull/955)
- 760fb4a: fixes [#959](https://github.com/UC-Davis-molecular-computing/scadnano/issues/959): display DNA sequence on extension in order 5' to 3' (David Doty) [#960](https://github.com/UC-Davis-molecular-computing/scadnano/pull/960)
- 1840933: fixes bug with setting extension name when no extensions are selected (David Doty) [#960](https://github.com/UC-Davis-molecular-computing/scadnano/pull/960)
- 35f4e9f: fixes bug with selecting strand "pieces" (domains/extensions/ends/etc) with new property `retain_strand_color_on_selection`, which was not being properly prop-drilled into those view components (David Doty) [#960](https://github.com/UC-Davis-molecular-computing/scadnano/pull/960)
- da99847: fixed some variable/file names (David Doty) [#972](https://github.com/UC-Davis-molecular-computing/scadnano/pull/972)
- c9c2894: fixed problem with non-unique React key when a strand has a 5' and a 3' extension adjacent to the same domain (David Doty) [#972](https://github.com/UC-Davis-molecular-computing/scadnano/pull/972)
- 2cfac1f: Update README.md (David Doty) [#972](https://github.com/UC-Davis-molecular-computing/scadnano/pull/972)
- 1e78e1e: Fixed the frequent "cannot read undefined" error in console (RayBipse) [#963](https://github.com/UC-Davis-molecular-computing/scadnano/pull/963)
- 63b66af: Fixes [#941](https://github.com/UC-Davis-molecular-computing/scadnano/issues/941) (RayBipse) [#963](https://github.com/UC-Davis-molecular-computing/scadnano/pull/963)
- b307a48: Changed names to snakes case and fixed outline bug (RayBipse) [#963](https://github.com/UC-Davis-molecular-computing/scadnano/pull/963)
- bf718f2: Fixed bug export SVG main view doesn't contain a viewbox (RayBipse) [#963](https://github.com/UC-Davis-molecular-computing/scadnano/pull/963)
- d0adc28: Merge branch 'dev' into 941-dna-sequences-justified (Ray Zhu) [#963](https://github.com/UC-Davis-molecular-computing/scadnano/pull/963)
- 3ce8c86: Fixed wrong merge resolve (RayBipse) [#963](https://github.com/UC-Davis-molecular-computing/scadnano/pull/963)
- 3850c48: Fixed bug where selected strands were pink (RayBipse) [#963](https://github.com/UC-Davis-molecular-computing/scadnano/pull/963)
- a6b06ac: re-ordered export menu (David Doty) [#963](https://github.com/UC-Davis-molecular-computing/scadnano/pull/963)
- 34ba098: added ability to exclude scaffolds from selection when using "select all with same..." (David Doty) [#972](https://github.com/UC-Davis-molecular-computing/scadnano/pull/972)
- 33a5630: closes [#964](https://github.com/UC-Davis-molecular-computing/scadnano/issues/964): exclude selected strands from export DNA sequences (Dave Doty) [#965](https://github.com/UC-Davis-molecular-computing/scadnano/pull/965)
- 77e21ef: Added the button for base pair display (RayBipse) [#966](https://github.com/UC-Davis-molecular-computing/scadnano/pull/966)
- 7c5645a: Closes [#897](https://github.com/UC-Davis-molecular-computing/scadnano/issues/897) (RayBipse) [#966](https://github.com/UC-Davis-molecular-computing/scadnano/pull/966)
- f842e25: Changed the layout for base pair display to checkboxes (RayBipse) [#966](https://github.com/UC-Davis-molecular-computing/scadnano/pull/966)
- 4e75ec2: closes [#588](https://github.com/UC-Davis-molecular-computing/scadnano/issues/588): export to oxView format (David Doty) [#971](https://github.com/UC-Davis-molecular-computing/scadnano/pull/971)

[Changes][v0.19.2]


<a id="v0.19.1"></a>
## [v0.19.1](https://github.com/UC-Davis-molecular-computing/scadnano/releases/tag/v0.19.1) - 2023-10-13

# Release notes

A few bug fixes.

## Commits
- 3e752ec: bumped version (David Doty) [#951](https://github.com/UC-Davis-molecular-computing/scadnano/pull/951)
- 7395f7f: changed "Select all with same..." trait named "IDT fields" to "Vendor fields" (David Doty) [#951](https://github.com/UC-Davis-molecular-computing/scadnano/pull/951)
- 21b7287: fixes [#904](https://github.com/UC-Davis-molecular-computing/scadnano/issues/904) large design should not hide strands on hover (Abhishek Gokhale) [#949](https://github.com/UC-Davis-molecular-computing/scadnano/pull/949)
- 7da7a68: Formatting changes (Abhishek Gokhale) [#949](https://github.com/UC-Davis-molecular-computing/scadnano/pull/949)
- 855fe21: Update README.md (David Doty) [#951](https://github.com/UC-Davis-molecular-computing/scadnano/pull/951)
- ca85360: Update README.md (David Doty) [#951](https://github.com/UC-Davis-molecular-computing/scadnano/pull/951)
- de91ace: Update README.md (David Doty) [#951](https://github.com/UC-Davis-molecular-computing/scadnano/pull/951)
- 0f73968: fixes bug in reading .sc files with old modification keys (David Doty) [#951](https://github.com/UC-Davis-molecular-computing/scadnano/pull/951)

[Changes][v0.19.1]


<a id="v0.19.0"></a>
## [v0.19.0](https://github.com/UC-Davis-molecular-computing/scadnano/releases/tag/v0.19.0) - 2023-09-07

# Release notes

## IDT fields renamed to Vendor fields
Previously, some fields had names specific to the DNA synthesis company IDT. Now, these have been renamed to the more generic "Vendor" fields:

![image](https://github.com/UC-Davis-molecular-computing/scadnano/assets/19274365/00b1fcac-2967-43e1-a7ab-b5fa0294be57)

Similarly, the field previously called "IDT text" for modifications has been renamed to "vendor code".

![image](https://github.com/UC-Davis-molecular-computing/scadnano/assets/19274365/244cf713-fea2-4888-b7a3-dcf19d8848d8)

The vendor code is used, the same as IDT text was, when exporting DNA sequences to IDT file formats via the Export-->DNA sequences menu.

A similar change was made in the Python package: https://github.com/UC-Davis-molecular-computing/scadnano-python-package/releases/tag/v0.19.0

The change was breaking for the Python package since code using the old field names will have to be re-written. It is not a breaking change if you only use the web interface, since the code reading older `.sc` files is backwards compatible with the old field names.

## Select all with same...
You can select a strand (or multiple strands) and pick Edit-->Copy/Paste/Select-->Select all with same... and select all strands that have the same "trait" as the currently selected strand.

A common case is to use Strand labels to generate "groups" of strands, where strands with the same label are considered in the same group. Then by selecting a strand with that label, and picking "Select all with same..." label:

![image](https://github.com/UC-Davis-molecular-computing/scadnano/assets/19274365/a424eae3-b3c2-43c3-b47d-27167158ec07)

![image](https://github.com/UC-Davis-molecular-computing/scadnano/assets/19274365/b0f60893-eb98-41fc-939f-fb0e4cfab91e)

all strands with the label are selected:

![image](https://github.com/UC-Davis-molecular-computing/scadnano/assets/19274365/f89a105a-8d11-4de6-ad19-5c18506dd5ab)



## Option for selection box/rope to use intersection instead of containment
In some graphics programs, selecting many objects with a single box will select all objects *entirely contained* within the box. In others, it will select any object *intersecting* any part of the box. Scadnano's default behavior is the former, but now the latter can be done through Edit-->Copy/Paste/Select-->Selection box intersection:

![image](https://github.com/UC-Davis-molecular-computing/scadnano/assets/19274365/51c5178b-d4b7-413e-a347-de54978f80a8)

Then draw a selection box:

![image](https://github.com/UC-Davis-molecular-computing/scadnano/assets/19274365/aa249425-54fa-43bd-8d7e-2ee1a3cbf2e5)

Note that all strands touching the box are selected:

![image](https://github.com/UC-Davis-molecular-computing/scadnano/assets/19274365/4a4fb925-5df9-4373-bf6c-35ee857625ee)

This also applies to rope select mode.

Note that, like with containment, the test for intersection is between the box (or rope-drawn polygon) and the *bounding box* containing the object (not the object itself). So for instance, although the selection box here does not appear to touch the strand, it does intersect the bounding box of the strand, 

![image](https://github.com/UC-Davis-molecular-computing/scadnano/assets/19274365/e1b7126a-e3c9-42cb-b288-c1aefe7f3ea8)

so the strand ends up selected:

![image](https://github.com/UC-Davis-molecular-computing/scadnano/assets/19274365/11859ccb-14fb-4f8b-a4af-76571d996b4f)



## Commits
- cb0d5a2: fixes [#902](https://github.com/UC-Davis-molecular-computing/scadnano/issues/902): make menu dropdown wider for Edit-->Copy/Paste/Select (Edwin Chang) [#905](https://github.com/UC-Davis-molecular-computing/scadnano/pull/905)
- 1117e88: bumped version (David Doty) [#943](https://github.com/UC-Davis-molecular-computing/scadnano/pull/943)
- ff1b027: moved add modification code from design_main_strand.dart to design_main_strand_modification.dart to keep similar code together (David Doty) [#943](https://github.com/UC-Davis-molecular-computing/scadnano/pull/943)
- 26bec37: fixed bug in regex for allowed bases on internal modification dialog (David Doty) [#920](https://github.com/UC-Davis-molecular-computing/scadnano/pull/920)
- 3e09fab: fixes [#919](https://github.com/UC-Davis-molecular-computing/scadnano/issues/919): display internal modifications un-attached to a base between bases (David Doty) [#920](https://github.com/UC-Davis-molecular-computing/scadnano/pull/920)
- da641ab: closes [#882](https://github.com/UC-Davis-molecular-computing/scadnano/issues/882): select all with same (David Doty) [#922](https://github.com/UC-Davis-molecular-computing/scadnano/pull/922)
- ac3cb52: formatting (David Doty) [#922](https://github.com/UC-Davis-molecular-computing/scadnano/pull/922)
- 4dece41: added helices as option for "Select all strands with same..." (David Doty) [#943](https://github.com/UC-Davis-molecular-computing/scadnano/pull/943)
- b4fa336: closes [#598](https://github.com/UC-Davis-molecular-computing/scadnano/issues/598): option for selection box and rope select to use intersection instead of containment (not yet implemented for rope select) (David Doty) [#923](https://github.com/UC-Davis-molecular-computing/scadnano/pull/923)
- 8ff9225: formatting (David Doty) [#923](https://github.com/UC-Davis-molecular-computing/scadnano/pull/923)
- b31c0dc: closes [#924](https://github.com/UC-Davis-molecular-computing/scadnano/issues/924): option for rope select polygon to use intersection instead of containment (David Doty) [#926](https://github.com/UC-Davis-molecular-computing/scadnano/pull/926)
- 7999921: Update menu.dart (David Doty) [#926](https://github.com/UC-Davis-molecular-computing/scadnano/pull/926)
- 3365b50: fixed example, but problem with [#921](https://github.com/UC-Davis-molecular-computing/scadnano/issues/921) still remains (David Doty) [#928](https://github.com/UC-Davis-molecular-computing/scadnano/pull/928)
- beb614f: closes [#929](https://github.com/UC-Davis-molecular-computing/scadnano/issues/929): rename IDTFields to VendorFields (David Doty) [#930](https://github.com/UC-Davis-molecular-computing/scadnano/pull/930)
- 1b6066e: added more tooltips to modification dialogs (David Doty) [#930](https://github.com/UC-Davis-molecular-computing/scadnano/pull/930)
- f325b61: bumped version (David Doty) [#930](https://github.com/UC-Davis-molecular-computing/scadnano/pull/930)
- 20a2352: fixed unit test (David Doty) [#930](https://github.com/UC-Davis-molecular-computing/scadnano/pull/930)
- 9abe176: Update design_footer.dart (David Doty) [#943](https://github.com/UC-Davis-molecular-computing/scadnano/pull/943)
- 6208ca5: added keyboard shortcuts to Undo and Redo menus and optional `keyboard_shortcut' prop to all `MenuDropdownRight` components (David Doty) [#943](https://github.com/UC-Davis-molecular-computing/scadnano/pull/943)
- da647f8: removed `display_connector` field from Modification JSON (David Doty) [#932](https://github.com/UC-Davis-molecular-computing/scadnano/pull/932)
- 690c148: closes [#931](https://github.com/UC-Davis-molecular-computing/scadnano/issues/931): remove field `Modification.id` (David Doty) [#932](https://github.com/UC-Davis-molecular-computing/scadnano/pull/932)
- f82700a: Update menu.dart (David Doty) [#943](https://github.com/UC-Davis-molecular-computing/scadnano/pull/943)
- 376956a: closes [#934](https://github.com/UC-Davis-molecular-computing/scadnano/issues/934): deal with non-unique Modification vendor codes (David Doty) [#935](https://github.com/UC-Davis-molecular-computing/scadnano/pull/935)
- 00cbd18: closes [#917](https://github.com/UC-Davis-molecular-computing/scadnano/issues/917): change deploy action to use node16 (Edwin Chang) [#936](https://github.com/UC-Davis-molecular-computing/scadnano/pull/936)
- d8107cb: update formatting and test actions to use latest `actions/checkout` (Edwin Chang) [#936](https://github.com/UC-Davis-molecular-computing/scadnano/pull/936)
- 07a8de3: moved "Show helix coordinates in side view" to View-->Helices submenu and made helix dialogs for setting grid position and position not use saved responses (David Doty) [#939](https://github.com/UC-Davis-molecular-computing/scadnano/pull/939)
- 33d2c56: closes [#938](https://github.com/UC-Davis-molecular-computing/scadnano/issues/938): changing from grid to no grid removes major ticks (David Doty) [#940](https://github.com/UC-Davis-molecular-computing/scadnano/pull/940)

[Changes][v0.19.0]


<a id="v0.18.10"></a>
## [v0.18.10](https://github.com/UC-Davis-molecular-computing/scadnano/releases/tag/v0.18.10) - 2023-08-26

Bug fix for editing IDT text of internal modifications.

## Commits
- 5d6434e: bumped version (David Doty) [#918](https://github.com/UC-Davis-molecular-computing/scadnano/pull/918)
- 4cc8fd3: Update design_main_strand.dart (David Doty) [#918](https://github.com/UC-Davis-molecular-computing/scadnano/pull/918)
- 571fda0: fixed bug in editing IDT text of internal modification (David Doty) [#918](https://github.com/UC-Davis-molecular-computing/scadnano/pull/918)

[Changes][v0.18.10]


<a id="v0.18.9"></a>
## [v0.18.9](https://github.com/UC-Davis-molecular-computing/scadnano/releases/tag/v0.18.9) - 2023-08-26

# Release notes

## Custom delimiters in exported DNA sequences
Added ability to control delimiter symbols in exported DNA sequence files, both delimiters between IDT fields (`;` in the example below) and between DNA sequences of different domains (`-` in the example below), e.g.,

![image](https://github.com/UC-Davis-molecular-computing/scadnano/assets/19274365/d70b1657-cf9e-4e23-947f-3c9bd261b918)

Which exports this line to a file: `strand 1;/5Biosg/-AAAAAAAA-CCCC/ISp9/CCCC-GGGGGGGG;25nm;STD`.

## Distinction between internal modifications that attach to a base, versus those between bases
Some internal modifications are attached to a base (e.g., internal biotin on a T: [`/iBiodT/`](https://www.idtdna.com/site/catalog/modifications/product/1105)) versus those that go in between bases (e.g., a spacer such as [`/ISp9/`](https://www.idtdna.com/site/catalog/modifications/product/1391)). Previously the web interface assumed all internal modifications are of the former type, and also assumed they could be attached to any base. Now in the web interface (as in the Python package), one can distinguish between these two types, and for modifications attached to a base, can specify a subset of bases that they can attach to (e.g., IDT's internal biotin may only be on a T base):

![image](https://github.com/UC-Davis-molecular-computing/scadnano/assets/19274365/025a04d7-0a0c-49a0-b91e-486d1b201098)


## Commits
- d00fe82: bumped version (David Doty) [#916](https://github.com/UC-Davis-molecular-computing/scadnano/pull/916)
- c219170: Update CONTRIBUTING.md (David Doty) [#916](https://github.com/UC-Davis-molecular-computing/scadnano/pull/916)
- 0ef4f44: fixes [#912](https://github.com/UC-Davis-molecular-computing/scadnano/issues/912): customize delimiter between domains in exported DNA sequences (David Doty) [#914](https://github.com/UC-Davis-molecular-computing/scadnano/pull/914)
- c9698af: closes [#913](https://github.com/UC-Davis-molecular-computing/scadnano/issues/913): handle internal modifications that go in between bases (David Doty) [#915](https://github.com/UC-Davis-molecular-computing/scadnano/pull/915)
- eff3768: fixed edit mod dialog to account for base vs. linker (David Doty) [#915](https://github.com/UC-Davis-molecular-computing/scadnano/pull/915)

[Changes][v0.18.9]


<a id="v0.18.8"></a>
## [v0.18.8](https://github.com/UC-Davis-molecular-computing/scadnano/releases/tag/v0.18.8) - 2023-08-24

Fixed (continuing) bug in helix roll relax algorithm to ignore intra-helix crossovers and inter-group crossovers.

## Commits
- 0007983: bumped version (David Doty) [#911](https://github.com/UC-Davis-molecular-computing/scadnano/pull/911)
- b82a8e9: fixes [#906](https://github.com/UC-Davis-molecular-computing/scadnano/issues/906): fix warning about unique React keys (David Doty) [#911](https://github.com/UC-Davis-molecular-computing/scadnano/pull/911)
- dd731bf: fixes null crash bug with showing newly created helix in newly created group (David Doty) [#911](https://github.com/UC-Davis-molecular-computing/scadnano/pull/911)
- dbdf509: fixed null pointer bug in footer strand details (David Doty) [#911](https://github.com/UC-Davis-molecular-computing/scadnano/pull/911)
- 663f28c: fixed helix roll relax algorithm to ignore intra-helix crossovers and inter-group crossovers (David Doty) [#911](https://github.com/UC-Davis-molecular-computing/scadnano/pull/911)
- c940c72: formatting (David Doty) [#911](https://github.com/UC-Davis-molecular-computing/scadnano/pull/911)

[Changes][v0.18.8]


<a id="v0.18.7"></a>
## [v0.18.7](https://github.com/UC-Davis-molecular-computing/scadnano/releases/tag/v0.18.7) - 2023-08-24

Bug fixes related to relaxing helix rolls.

## Commits
- b1aca0e: bumped version (David Doty) [#910](https://github.com/UC-Davis-molecular-computing/scadnano/pull/910)
- 2a8f685: Update menu.dart (David Doty) [#910](https://github.com/UC-Davis-molecular-computing/scadnano/pull/910)
- 240c772: Update menu.dart (David Doty) [#910](https://github.com/UC-Davis-molecular-computing/scadnano/pull/910)
- b85e234: added explanation of Ctrl+click for columns of insertions/deletions to tooltip text for those Edit Mode buttons (David Doty) [#910](https://github.com/UC-Davis-molecular-computing/scadnano/pull/910)
- 98d9aec: fixed bug in relaxing helix rolls with intrahelix crossovers and added unit test for that case (David Doty) [#910](https://github.com/UC-Davis-molecular-computing/scadnano/pull/910)
- 880194f: fixed relax helix rolls to ignore inter-group crossovers (David Doty) [#910](https://github.com/UC-Davis-molecular-computing/scadnano/pull/910)

[Changes][v0.18.7]


<a id="v0.18.6"></a>
## [v0.18.6](https://github.com/UC-Davis-molecular-computing/scadnano/releases/tag/v0.18.6) - 2023-08-20

Fixed bugs in helix relax roll algorithm.

## Commits
- 18bf88f: bumped version (David Doty) [#909](https://github.com/UC-Davis-molecular-computing/scadnano/pull/909)
- fca783f: added (commented out) code for faster-rendering base pair lines, but that will not work when exporting selected strands to SVG (David Doty) [#909](https://github.com/UC-Davis-molecular-computing/scadnano/pull/909)
- 30ffaca: fixed bug in relaxing helix rolls with loopouts (David Doty) [#909](https://github.com/UC-Davis-molecular-computing/scadnano/pull/909)
- 4c65f2d: Update menu.dart (David Doty) [#909](https://github.com/UC-Davis-molecular-computing/scadnano/pull/909)
- db57719: fixes [#907](https://github.com/UC-Davis-molecular-computing/scadnano/issues/907): fix bug with relaxing helix rolls (David Doty) [#908](https://github.com/UC-Davis-molecular-computing/scadnano/pull/908)

[Changes][v0.18.6]


<a id="v0.18.5"></a>
## [v0.18.5](https://github.com/UC-Davis-molecular-computing/scadnano/releases/tag/v0.18.5) - 2023-08-18

# Release notes

Minor update re-arranging Edit menu.

## Commits
- 060b609: bumped version (David Doty) [#903](https://github.com/UC-Davis-molecular-computing/scadnano/pull/903)
- 3416b97: rearranged menu (David Doty) [#903](https://github.com/UC-Davis-molecular-computing/scadnano/pull/903)
- e239f29: Update menu.dart (David Doty) [#903](https://github.com/UC-Davis-molecular-computing/scadnano/pull/903)
- 6a5608c: Update menu.dart (David Doty) [#903](https://github.com/UC-Davis-molecular-computing/scadnano/pull/903)

[Changes][v0.18.5]


<a id="v0.18.4"></a>
## [v0.18.4](https://github.com/UC-Davis-molecular-computing/scadnano/releases/tag/v0.18.4) - 2023-08-18

# Release notes

## automatically set Helix rolls based on crossover locations ("relax" the rolls)
In this design, the crossovers are well placed relative to each other, but the helix rolls need to be rotated. As the slice bar shows, with the default roll of 0, the crossovers do not point at the helices they connect to:

![image](https://github.com/UC-Davis-molecular-computing/scadnano/assets/19274365/325b2b42-d7bd-4253-b949-37a7bfac23e9)

![image](https://github.com/UC-Davis-molecular-computing/scadnano/assets/19274365/45ae7174-0c4f-4055-95dc-e5ded60c84b2)

By selecting "Edit-->Helix rolls-->Set helix rolls to unstrain crossovers":

![image](https://github.com/UC-Davis-molecular-computing/scadnano/assets/19274365/2410685d-6a5f-4ac1-b41a-df6b1aad5cda)

The helix rolls are set to minimize "strain" in the crossovers:

![image](https://github.com/UC-Davis-molecular-computing/scadnano/assets/19274365/59b9cdf8-5e68-4ca0-bd8a-0c007011a745)

![image](https://github.com/UC-Davis-molecular-computing/scadnano/assets/19274365/9d1c46de-0819-4d55-913a-fb3528ebde54)

Formally, the strain is defined as the square of the angular distance between the "ideal" angle for the crossover (i.e., the relative angle of the other helix to which it is connecting) and the crossover's current angle. The roll is set so as to minimize this total strain across all crossovers in each helix.

The reason to minimize the sum of the squared angular distances is that, if we model each crossover as an angular spring exerting a rotational force on the helix proportional to its displacement from the "ideal" angle (pointing directly at the other helix), this minimizes the total energy stored in the springs.


## Commits
- beb3335: Fixes [#20](https://github.com/UC-Davis-molecular-computing/scadnano/issues/20), add shadow filter for domains (Benjamin Lee) [#480](https://github.com/UC-Davis-molecular-computing/scadnano/pull/480)
- 8d0454d: Remove stopgap styling of domains on hover (Benjamin Lee) [#480](https://github.com/UC-Davis-molecular-computing/scadnano/pull/480)
- e2d0d70: closes [#849](https://github.com/UC-Davis-molecular-computing/scadnano/issues/849)-give-more-useful-error-message-when-sc-file-format-is-incorrect (Pranav Gupta) [#866](https://github.com/UC-Davis-molecular-computing/scadnano/pull/866)
- fbe8e08: closes and fixes [#849](https://github.com/UC-Davis-molecular-computing/scadnano/issues/849)-give-more-useful-error-message-when-sc-file-format-is-incorrect (Pranav Gupta) [#866](https://github.com/UC-Davis-molecular-computing/scadnano/pull/866)
- 7435548: closes and fixes a typo in [#849](https://github.com/UC-Davis-molecular-computing/scadnano/issues/849)-give-more-useful-error-message-when-sc-file-format-is-incorrect (Pranav Gupta) [#866](https://github.com/UC-Davis-molecular-computing/scadnano/pull/866)
- 406b8bf: closes, updates, and fixes [#849](https://github.com/UC-Davis-molecular-computing/scadnano/issues/849)-give-more-useful-error-message-when-sc-file-format-is-incorrect (Pranav Gupta) [#866](https://github.com/UC-Davis-molecular-computing/scadnano/pull/866)
- 95e5a84: closes, updates, and fixes [#849](https://github.com/UC-Davis-molecular-computing/scadnano/issues/849)-give-more-useful-error-message-when-sc-file-format-is-incorrect (Pranav Gupta) [#866](https://github.com/UC-Davis-molecular-computing/scadnano/pull/866)
- 62160c5: closes additional changes in [#849](https://github.com/UC-Davis-molecular-computing/scadnano/issues/849)-give-more-useful-error-message-when-sc-file-format-is-incorrect (Pranav Gupta) [#866](https://github.com/UC-Davis-molecular-computing/scadnano/pull/866)
- f1c584f: closes and formats in  [#849](https://github.com/UC-Davis-molecular-computing/scadnano/issues/849)-give-more-useful-error-message-when-sc-file-format-is-incorrect (Pranav Gupta) [#866](https://github.com/UC-Davis-molecular-computing/scadnano/pull/866)
- 5e0d8eb: closes again1 [#849](https://github.com/UC-Davis-molecular-computing/scadnano/issues/849)-give-more-useful-error-message-when-sc-file-format-is-incorrect (Pranav Gupta) [#866](https://github.com/UC-Davis-molecular-computing/scadnano/pull/866)
- 7d28900: closes again2 [#849](https://github.com/UC-Davis-molecular-computing/scadnano/issues/849)-give-more-useful-error-message-when-sc-file-format-is-incorrect (Pranav Gupta) [#866](https://github.com/UC-Davis-molecular-computing/scadnano/pull/866)
- 42d78d8: closes (finally) [#849](https://github.com/UC-Davis-molecular-computing/scadnano/issues/849)-give-more-useful-error-message-when-sc-file-format-is-incorrect (Pranav Gupta) [#866](https://github.com/UC-Davis-molecular-computing/scadnano/pull/866)
- 7c23d9c: closes (again) [#849](https://github.com/UC-Davis-molecular-computing/scadnano/issues/849)-give-more-useful-error-message-when-sc-file-format-is-incorrect (Pranav Gupta) [#866](https://github.com/UC-Davis-molecular-computing/scadnano/pull/866)
- 2dcee78: closes bug [#849](https://github.com/UC-Davis-molecular-computing/scadnano/issues/849)-give-more-useful-error-message-when-sc-file-format-is-incorrect (Pranav Gupta) [#866](https://github.com/UC-Davis-molecular-computing/scadnano/pull/866)
- f485b0d: closes the bug [#849](https://github.com/UC-Davis-molecular-computing/scadnano/issues/849)-give-more-useful-error-message-when-sc-file-format-is-incorrect (Pranav Gupta) [#866](https://github.com/UC-Davis-molecular-computing/scadnano/pull/866)
- 77a4c54: bumped version (David Doty) [#901](https://github.com/UC-Davis-molecular-computing/scadnano/pull/901)
- 87c3f10: added Helix.roll and backbond angles at slice bar position to side view Helix tooltip text (David Doty) [#901](https://github.com/UC-Davis-molecular-computing/scadnano/pull/901)
- b4abdae: fixed setting helix roll saved response to be current value of roll (David Doty) [#901](https://github.com/UC-Davis-molecular-computing/scadnano/pull/901)
- 4cdb3c4: changed modification Select Mode icon to have capital M instead of b (David Doty) [#901](https://github.com/UC-Davis-molecular-computing/scadnano/pull/901)
- 68d7f50: implemented logic for relaxing helix rolls based on crossover locations (not in UI yet) (David Doty) [#900](https://github.com/UC-Davis-molecular-computing/scadnano/pull/900)
- bb6db46: Update helix_relax_rolls_test.dart (David Doty) [#900](https://github.com/UC-Davis-molecular-computing/scadnano/pull/900)
- 33a6702: more unit tests (David Doty) [#900](https://github.com/UC-Davis-molecular-computing/scadnano/pull/900)
- e55eda9: closes [#843](https://github.com/UC-Davis-molecular-computing/scadnano/issues/843): automatically set Helix rolls based on crossover locations ("relax" the rolls) (David Doty) [#900](https://github.com/UC-Davis-molecular-computing/scadnano/pull/900)
- 6c15bb4: fixed bug with relaxing helix roll on helix with no crossovers and added unit test for that case (David Doty) [#901](https://github.com/UC-Davis-molecular-computing/scadnano/pull/901)

[Changes][v0.18.4]


<a id="v0.18.3"></a>
## [v0.18.3](https://github.com/UC-Davis-molecular-computing/scadnano/releases/tag/v0.18.3) - 2023-08-05

# Release notes

## Export SVG file of selected strands
Previously it was only possible to export the entire main view (view of all strands and helices). Now, you can select some strands and export only them:

![image](https://github.com/UC-Davis-molecular-computing/scadnano/assets/19274365/9b72e80c-2a39-4c7e-a3ca-074df190fa04)

Which saves this SVG file:

![image](https://github.com/UC-Davis-molecular-computing/scadnano/assets/19274365/6f8eab0b-bafa-41dd-bad6-c10dfaefcfcb)

There is a separate feature ([#740](https://github.com/UC-Davis-molecular-computing/scadnano/issues/740), see also notes below) in which selected strands can be copied into an image in the system clipboard and pasted into other programs, such as Powerpoint or Inkscape. However, this is not a SVG image, it is a PNG (bitmap) image that will be pixelated on zoom-in:

![image](https://github.com/UC-Davis-molecular-computing/scadnano/assets/19274365/32c2f943-520e-4559-a252-6f702838ffb0)

It takes more takes more work to use *Export-->SVG of selected strands* for such transferring of images (since you have to save a file, then import that file into the other program), but retains the vector graphics that remain sharp when zoomed in.


## Copy bitmap image of selected strands to clipboard
You can select some strands: and copy a (PNG bitmap) image of them to the clipboard by pressing Ctrl+I (or *Edit-->Copy image*), 

![image](https://github.com/UC-Davis-molecular-computing/scadnano/assets/19274365/0cd6102b-00c6-456e-b185-3c51e4fb59df)

which can be pasted into other image programs such as Powerpoint or Inkscape:

![image](https://github.com/UC-Davis-molecular-computing/scadnano/assets/19274365/f47720cb-bff5-4077-bb96-4af5ff17c560)

However, since this is a bitmap image, it will be pixelated on zoom-in:

![image](https://github.com/UC-Davis-molecular-computing/scadnano/assets/19274365/6884739f-333a-4c77-ae9a-e5ba900be406)


To save a vector graphics image (which will not pixelate on zoom-in), use *Export-->SVG of selected strands*. This is a bit more effort since it saves to a file, which then needs to be imported into Powerpoint/Inkscape/other image programs, but it will retain sharpness on zoom-in.

## Commits
- 4a58ae6: selected strands svg download (rishabhmudradi) [#769](https://github.com/UC-Davis-molecular-computing/scadnano/pull/769)
- 2de786c: get copy image to work and fix (sarahayu) [#769](https://github.com/UC-Davis-molecular-computing/scadnano/pull/769)
- 23efce4: fix dimensions of generated image to not be dependent on browser window size (sarahayu) [#769](https://github.com/UC-Davis-molecular-computing/scadnano/pull/769)
- ed78fb0: closes [#740](https://github.com/UC-Davis-molecular-computing/scadnano/issues/740) copy image of selected objects (sarahayu) [#769](https://github.com/UC-Davis-molecular-computing/scadnano/pull/769)
- 7631f1c: Update constants.dart (David Doty) [#896](https://github.com/UC-Davis-molecular-computing/scadnano/pull/896)
- bbac202: Merge branch 'dev' into copy-image-of-selected-objects-[#740](https://github.com/UC-Davis-molecular-computing/scadnano/issues/740) (Abhishek Gokhale) [#769](https://github.com/UC-Davis-molecular-computing/scadnano/pull/769)
- 98a364b: Code formatting for previous commits to this branch (Abhishek Gokhale) [#769](https://github.com/UC-Davis-molecular-computing/scadnano/pull/769)
- 46825b2: closes [#887](https://github.com/UC-Davis-molecular-computing/scadnano/issues/887) save SVG file with image of selected objects (Abhishek Gokhale) [#893](https://github.com/UC-Davis-molecular-computing/scadnano/pull/893)
- 2660d12: Copy image of selected objects [#740](https://github.com/UC-Davis-molecular-computing/scadnano/issues/740) ([#769](https://github.com/UC-Davis-molecular-computing/scadnano/issues/769)) (sarahayu) [#769](https://github.com/UC-Davis-molecular-computing/scadnano/pull/769)
- 89f1951: Merge branch 'dev' into 887-save-svg-file-with-image-of-selected-objects (Abhishek Gokhale) [#893](https://github.com/UC-Davis-molecular-computing/scadnano/pull/893)
- 77ae867: Fixed required changes for [#887](https://github.com/UC-Davis-molecular-computing/scadnano/issues/887): alert on no strand selected & changing menu item name (Abhishek Gokhale) [#893](https://github.com/UC-Davis-molecular-computing/scadnano/pull/893)
- 94e2454: altered error message when exporting selected strands SVG when no strands are selected, and added explicitly declared return type to some functions (David Doty) [#893](https://github.com/UC-Davis-molecular-computing/scadnano/pull/893)
- 6921f62: Update export_svg.dart (David Doty) [#893](https://github.com/UC-Davis-molecular-computing/scadnano/pull/893)
- 8a9e716: changed name of action from `CopySVG` to `CopySelectedStandsToClipboardImage`, which is more accurate given what it actually does (David Doty) [#896](https://github.com/UC-Davis-molecular-computing/scadnano/pull/896)
- 0f1a7ac: added Edit menu item for "Copy image of selected strands" (David Doty) [#896](https://github.com/UC-Davis-molecular-computing/scadnano/pull/896)
- c9830cf: fixed menu for Copy Image (David Doty) [#896](https://github.com/UC-Davis-molecular-computing/scadnano/pull/896)

[Changes][v0.18.3]


<a id="v0.18.2"></a>
## [v0.18.2](https://github.com/UC-Davis-molecular-computing/scadnano/releases/tag/v0.18.2) - 2023-07-23

Fixes bug in [#883](https://github.com/UC-Davis-molecular-computing/scadnano/issues/883).

## Commits
- 0cca8d2: bumped version (David Doty) [#892](https://github.com/UC-Davis-molecular-computing/scadnano/pull/892)
- 46a491d: updated tooltips for edit right side menu (David Doty) [#892](https://github.com/UC-Davis-molecular-computing/scadnano/pull/892)
- 96fc029: fixes [#883](https://github.com/UC-Davis-molecular-computing/scadnano/issues/883): fix bug where cannot draw strand bound to other strand (David Doty) [#891](https://github.com/UC-Davis-molecular-computing/scadnano/pull/891)

[Changes][v0.18.2]


<a id="v0.18.1"></a>
## [v0.18.1](https://github.com/UC-Davis-molecular-computing/scadnano/releases/tag/v0.18.1) - 2023-07-22

# Release notes

## Reverse strand DNA can be displayed right side up

Before:

![image](https://github.com/UC-Davis-molecular-computing/scadnano/assets/19274365/7bc9ebaa-e3b2-44c1-baba-7715e3ddb013)

Now (via View-->DNA-->Display reverse DNA right side up):

![image](https://github.com/UC-Davis-molecular-computing/scadnano/assets/19274365/d664ab42-20fd-4ae5-9a7c-4be07a29dd84)


## Commits
- b4bea45: added variables to storables (Aaron Lin) [#859](https://github.com/UC-Davis-molecular-computing/scadnano/pull/859)
- c739b6a: Made action and reducer (Aaron Lin) [#859](https://github.com/UC-Davis-molecular-computing/scadnano/pull/859)
- 443d282: enabled display of reverse DNA sequences (Aaron-Lin-0) [#859](https://github.com/UC-Davis-molecular-computing/scadnano/pull/859)
- de1014f: added reverse option for dna_sequence_on_insertion and also changed dominantbaseline to hanging (Aaron-Lin-0) [#859](https://github.com/UC-Davis-molecular-computing/scadnano/pull/859)
- 44b206b: Added right side up option into DNA menu item (Abhishek Gokhale) [#859](https://github.com/UC-Davis-molecular-computing/scadnano/pull/859)
- 3eb0cd2: flipped insertions (Aaron-Lin-0) [#859](https://github.com/UC-Davis-molecular-computing/scadnano/pull/859)
- 0a2d440: closes [#794](https://github.com/UC-Davis-molecular-computing/scadnano/issues/794): View option to display reverse DNA right-side up (sarahayu) [#859](https://github.com/UC-Davis-molecular-computing/scadnano/pull/859)
- 944d65a: Update menu.dart (Dave Doty) [#859](https://github.com/UC-Davis-molecular-computing/scadnano/pull/859)
- 6f5ba04: Merge branch 'dev' into 794-view-option-to-display-reverse-dna-right-side-up (sarahayu) [#859](https://github.com/UC-Davis-molecular-computing/scadnano/pull/859)
- cc3233e: Merge branch 'dev' into 794-view-option-to-display-reverse-dna-right-side-up (David Doty) [#859](https://github.com/UC-Davis-molecular-computing/scadnano/pull/859)
- 5c1b49e: formatting (David Doty) [#859](https://github.com/UC-Davis-molecular-computing/scadnano/pull/859)
- 86815e9: bumped version (David Doty) [#859](https://github.com/UC-Davis-molecular-computing/scadnano/pull/859)
- 68e99ab: formatting (David Doty) [#859](https://github.com/UC-Davis-molecular-computing/scadnano/pull/859)

[Changes][v0.18.1]


<a id="v0.18.0"></a>
## [v0.18.0](https://github.com/UC-Davis-molecular-computing/scadnano/releases/tag/v0.18.0) - 2023-07-22

# Release notes

## Edit labels on Strand/Domain/Loopout/Extension

Strands (and "substrands", meaning domains, loopouts and extensions) can have an optional "label" field. Unlike the name field, which is (not required to be, but usually is) unique, one might want to track a "group" of related strands by assigning them all the same label.

Now the label can be edited in the web interface.

![image](https://github.com/UC-Davis-molecular-computing/scadnano/assets/19274365/f59455ea-5d70-4cec-9ea1-1508fda758b4)

It can get crowded if many of these are displayed:

![image](https://github.com/UC-Davis-molecular-computing/scadnano/assets/19274365/af104bbb-719d-435f-ab5e-a78eddc4ccd8)

but it's handy when some are hidden:

![image](https://github.com/UC-Davis-molecular-computing/scadnano/assets/19274365/1818aa4d-88a3-491b-ab8f-4a05bc26d4c0)

The view options are configurable under the menu View-->Strand/domain names/labels

![image](https://github.com/UC-Davis-molecular-computing/scadnano/assets/19274365/3d482ed3-a409-4021-b943-e588bc661687)

## Features
- added CanDo export [#852](https://github.com/UC-Davis-molecular-computing/scadnano/pull/852) ([Edward Hesketh](https://github.com/UC-Davis-molecular-computing/scadnano/commit/686aa107d398236af9d3bd8fc13c6f58ab12701b))

## Commits
- a875818: started debugging the issue (Ho-Chih) [#854](https://github.com/UC-Davis-molecular-computing/scadnano/pull/854)
- 41061d0: bumped version (David Doty) [#851](https://github.com/UC-Davis-molecular-computing/scadnano/pull/851)
- e968117: added older versions (David Doty) [#851](https://github.com/UC-Davis-molecular-computing/scadnano/pull/851)
- 2f24b82: fixes [#842](https://github.com/UC-Davis-molecular-computing/scadnano/issues/842): Move Autostaple scripts to new cloud service (sarahayu) [#848](https://github.com/UC-Davis-molecular-computing/scadnano/pull/848)
- 381b141: added p8634 variant of M13 (David Doty) [#851](https://github.com/UC-Davis-molecular-computing/scadnano/pull/851)
- 5cd3133: updated Ubuntu to 22 for unit test CI (David Doty) [#851](https://github.com/UC-Davis-molecular-computing/scadnano/pull/851)
- 8224fa0: removed print statements from unit tests (David Doty) [#851](https://github.com/UC-Davis-molecular-computing/scadnano/pull/851)
- f92c727: bumped version and updated deprecated Ubuntu version in release action (David Doty) [#888](https://github.com/UC-Davis-molecular-computing/scadnano/pull/888)
- 29614dc: bumped Ubuntu required version for gh-pages actions (David Doty) [#888](https://github.com/UC-Davis-molecular-computing/scadnano/pull/888)
- c20dc42: added a dockerfile (Edward Hesketh) [#853](https://github.com/UC-Davis-molecular-computing/scadnano/pull/853)
- d78eb93: added a script for running the dockerfile (Edward Hesketh) [#853](https://github.com/UC-Davis-molecular-computing/scadnano/pull/853)
- 8ad795b: made script executable (Edward Hesketh) [#853](https://github.com/UC-Davis-molecular-computing/scadnano/pull/853)
- 2bac00d: updated title and tooltip for cadnano v2-style DNA sequence export (David Doty) [#888](https://github.com/UC-Davis-molecular-computing/scadnano/pull/888)
- 1644199: added instructions for using Docker (Edward Hesketh) [#853](https://github.com/UC-Davis-molecular-computing/scadnano/pull/853)
- 4d62c38: fixes [#830](https://github.com/UC-Davis-molecular-computing/scadnano/issues/830): project crashes when control clicking to unselect strand on different helix groups (rishabhmudradi) [#854](https://github.com/UC-Davis-molecular-computing/scadnano/pull/854)
- 6b49900: remove print statement (sarahayu) [#854](https://github.com/UC-Davis-molecular-computing/scadnano/pull/854)
- 0c9a754: rename deprecated getDerivedStateFromProps (sarahayu) [#856](https://github.com/UC-Davis-molecular-computing/scadnano/pull/856)
- 103ebf0: fixes [#836](https://github.com/UC-Davis-molecular-computing/scadnano/issues/836): upgrade colorpicker (sarahayu) [#856](https://github.com/UC-Davis-molecular-computing/scadnano/pull/856)
- 0b1a7df: changed refs to Dart 2.13.4 to 2.13 after seeing error in Mac installation (David Doty) [#888](https://github.com/UC-Davis-molecular-computing/scadnano/pull/888)
- 45c197d: Update CONTRIBUTING.md (David Doty) [#888](https://github.com/UC-Davis-molecular-computing/scadnano/pull/888)
- f54f2e0: Update CONTRIBUTING.md (David Doty) [#888](https://github.com/UC-Davis-molecular-computing/scadnano/pull/888)
- 11bec84: Update CONTRIBUTING.md (David Doty) [#888](https://github.com/UC-Davis-molecular-computing/scadnano/pull/888)
- 2a858c0: testing for overlap (rishabhmudradi) [#860](https://github.com/UC-Davis-molecular-computing/scadnano/pull/860)
- 8f05652: fix detecting overlaps when start is to the right of end (Edwin Chang) [#860](https://github.com/UC-Davis-molecular-computing/scadnano/pull/860)
- 23655a5: Merge branch 'dev' into 855-overlapping-domains-should-not-be-able-to-be-drawn (Edwin Chang) [#860](https://github.com/UC-Davis-molecular-computing/scadnano/pull/860)
- 848df49: fixes [#810](https://github.com/UC-Davis-molecular-computing/scadnano/issues/810): fix bug with moving potential crossover from one DNA end to another (Edwin Chang) [#861](https://github.com/UC-Davis-molecular-computing/scadnano/pull/861)
- 962744b: fixed 7650-->7560 error in M13 variant (Dave Doty) [#888](https://github.com/UC-Davis-molecular-computing/scadnano/pull/888)
- d4b4e30: fixed 7650-->7560 error in M13 variants (Dave Doty) [#888](https://github.com/UC-Davis-molecular-computing/scadnano/pull/888)
- ca8197e: changed name of variable `strand` to `strand_creation` (David Doty) [#860](https://github.com/UC-Davis-molecular-computing/scadnano/pull/860)
- 8c5fb0d: changed name of M13 variant from p7650 to 7560 (David Doty) [#888](https://github.com/UC-Davis-molecular-computing/scadnano/pull/888)
- dc33186: added strand DNA index to mouseover footer information (David Doty) [#888](https://github.com/UC-Davis-molecular-computing/scadnano/pull/888)
- ced51f9: fixes [#855](https://github.com/UC-Davis-molecular-computing/scadnano/issues/855): overlapping domains should not be able to be drawn (sarahayu) [#860](https://github.com/UC-Davis-molecular-computing/scadnano/pull/860)
- 3475b15: closes [#777](https://github.com/UC-Davis-molecular-computing/scadnano/issues/777) add dart format configuration options to text file stored… ([#864](https://github.com/UC-Davis-molecular-computing/scadnano/issues/864)) (Abhishek Gokhale) [#864](https://github.com/UC-Davis-molecular-computing/scadnano/pull/864)
- 396b90b: fixes [#858](https://github.com/UC-Davis-molecular-computing/scadnano/issues/858) crashes when adding base pair lines ([#865](https://github.com/UC-Davis-molecular-computing/scadnano/issues/865)) (Abhishek Gokhale) [#865](https://github.com/UC-Davis-molecular-computing/scadnano/pull/865)
- e865ba8: closes [#469](https://github.com/UC-Davis-molecular-computing/scadnano/issues/469); add ability to edit label of Strand/Domain/Loopout/Extension (David Doty) [#871](https://github.com/UC-Davis-molecular-computing/scadnano/pull/871)
- 5ab63c2: Update CONTRIBUTING.md (David Doty) [#871](https://github.com/UC-Davis-molecular-computing/scadnano/pull/871)
- 6587cb8: formatting (David Doty) [#871](https://github.com/UC-Davis-molecular-computing/scadnano/pull/871)
- afdc3f7: closes [#874](https://github.com/UC-Davis-molecular-computing/scadnano/issues/874): option to use row-major order in plates (David Doty) [#875](https://github.com/UC-Davis-molecular-computing/scadnano/pull/875)
- 2272045: put tooltips for dialog checkboxes/textareas/etc. on label element so that the mouseover on either the checkbox or the adjacent text will bring up the tooltip (David Doty) [#875](https://github.com/UC-Davis-molecular-computing/scadnano/pull/875)
- 773ab7d: added better support for tooltips in radio/select dialogs, and added tooltips to DNA export dialog explaining the options (David Doty) [#875](https://github.com/UC-Davis-molecular-computing/scadnano/pull/875)
- af4171e: added strand label and font size adjustments to menu and AppState (labels not yet being displayed in view) (David Doty) [#877](https://github.com/UC-Davis-molecular-computing/scadnano/pull/877)
- 7266029: prop-drilled props for strand labels to React components (David Doty) [#877](https://github.com/UC-Davis-molecular-computing/scadnano/pull/877)
- 57b9c39: Update design_main_strand.dart (David Doty) [#877](https://github.com/UC-Davis-molecular-computing/scadnano/pull/877)
- 68d39c1: closes [#872](https://github.com/UC-Davis-molecular-computing/scadnano/issues/872) make separate GitHub action for formatting check ([#876](https://github.com/UC-Davis-molecular-computing/scadnano/issues/876)) (Abhishek Gokhale) [#876](https://github.com/UC-Davis-molecular-computing/scadnano/pull/876)
- 4853bd8: closes [#873](https://github.com/UC-Davis-molecular-computing/scadnano/issues/873): display labels; only for strands for now, still need to implement display of substrand labels (Dave Doty) [#877](https://github.com/UC-Davis-molecular-computing/scadnano/pull/877)
- 5a27e81: display labels on domain (not yet loopout or extension) (David Doty) [#877](https://github.com/UC-Davis-molecular-computing/scadnano/pull/877)
- f3c1b14: fixed bug with booleans for showing names and labels (David Doty) [#877](https://github.com/UC-Davis-molecular-computing/scadnano/pull/877)
- 3cb763a: show loopout and extension labels (David Doty) [#877](https://github.com/UC-Davis-molecular-computing/scadnano/pull/877)
- 9d3c6dc: Update test.sh (David Doty) [#877](https://github.com/UC-Davis-molecular-computing/scadnano/pull/877)
- 7a06504: formatting (David Doty) [#877](https://github.com/UC-Davis-molecular-computing/scadnano/pull/877)
- 27aa84c: Update design_main_strand.dart (David Doty) [#888](https://github.com/UC-Davis-molecular-computing/scadnano/pull/888)
- 58ee289: adjusted names and messages in dart formatting action (David Doty) [#888](https://github.com/UC-Davis-molecular-computing/scadnano/pull/888)
- 1636600: closes [#878](https://github.com/UC-Davis-molecular-computing/scadnano/issues/878): change label type to string (David Doty) [#880](https://github.com/UC-Davis-molecular-computing/scadnano/pull/880)
- c1ecd99: formatted actions.dart (David Doty) [#880](https://github.com/UC-Davis-molecular-computing/scadnano/pull/880)
- 474f9e1: bumped version and removed all old versions except for max patch number within each minor version (David Doty) [#888](https://github.com/UC-Davis-molecular-computing/scadnano/pull/888)
- 45ee3a2: added `interval_intersect` to help with [#598](https://github.com/UC-Davis-molecular-computing/scadnano/issues/598) (David Doty) [#888](https://github.com/UC-Davis-molecular-computing/scadnano/pull/888)
- 3e8ffa2: renamed some variables/methods to use domain instead of substrand (David Doty) [#888](https://github.com/UC-Davis-molecular-computing/scadnano/pull/888)
- 262b16c: fixes [#884](https://github.com/UC-Davis-molecular-computing/scadnano/issues/884): disallow assigning DNA complements when there are unpaired deletions/insertions (David Doty) [#886](https://github.com/UC-Davis-molecular-computing/scadnano/pull/886)
- 3177f18: Update assign_or_remove_dna_reducer.dart (David Doty) [#886](https://github.com/UC-Davis-molecular-computing/scadnano/pull/886)

[Changes][v0.18.0]


<a id="v0.17.13"></a>
## [v0.17.13](https://github.com/UC-Davis-molecular-computing/scadnano/releases/tag/v0.17.13) - 2023-04-04

Added p8634 as a variant of M13 available for DNA sequence assignment.

Github action for generating release notes is currently broken, so commits are not listed here. To see them, see PR [#851](https://github.com/UC-Davis-molecular-computing/scadnano/issues/851).

[Changes][v0.17.13]


<a id="v0.17.12"></a>
## [v0.17.12](https://github.com/UC-Davis-molecular-computing/scadnano/releases/tag/v0.17.12) - 2023-03-12

Fixed [#845](https://github.com/UC-Davis-molecular-computing/scadnano/issues/845), an annoying bug that showed up on the production server but not locally, due to differences between the dev and production compilers for Dart.

## Commits
- 6346c08: bump version (David Doty) [#847](https://github.com/UC-Davis-molecular-computing/scadnano/pull/847)
- 8b9bf2d: fixed [#845](https://github.com/UC-Davis-molecular-computing/scadnano/issues/845)  click dragging extension ends crashes (Ho-Chih) [#846](https://github.com/UC-Davis-molecular-computing/scadnano/pull/846)
- 8cdac35: Added fix comment (Ho-Chih) [#846](https://github.com/UC-Davis-molecular-computing/scadnano/pull/846)

[Changes][v0.17.12]


<a id="v0.17.11"></a>
## [v0.17.11](https://github.com/UC-Davis-molecular-computing/scadnano/releases/tag/v0.17.11) - 2023-03-01

One new feature: ability to click-drag ends of extensions to change the displayed length and angle of the extension.

## Commits
- ace3a4e: closes [#791](https://github.com/UC-Davis-molecular-computing/scadnano/issues/791): add guide on installing older webdev (Edwin Chang) [#809](https://github.com/UC-Davis-molecular-computing/scadnano/pull/809)
- a5ded50: Add store for potential extensions (Edwin Chang) [#840](https://github.com/UC-Davis-molecular-computing/scadnano/pull/840)
- bbe8b29: Add actions and serializers (Edwin Chang) [#840](https://github.com/UC-Davis-molecular-computing/scadnano/pull/840)
- 06c1f5a: continued implementation of extensions move actions (Ho-Chih) [#840](https://github.com/UC-Davis-molecular-computing/scadnano/pull/840)
- c5a0a61: rename potential extension to dnaextensionmove (sarahayu) [#840](https://github.com/UC-Davis-molecular-computing/scadnano/pull/840)
- 2d10289: fix compile error (sarahayu) [#840](https://github.com/UC-Davis-molecular-computing/scadnano/pull/840)
- 7426fbc: Update naming, call move start action (Edwin Chang) [#840](https://github.com/UC-Davis-molecular-computing/scadnano/pull/840)
- 51a28ef: Show extension moving (Edwin Chang) [#840](https://github.com/UC-Davis-molecular-computing/scadnano/pull/840)
- ffc39cf: extension end is now pink! (sarahayu) [#840](https://github.com/UC-Davis-molecular-computing/scadnano/pull/840)
- 74d4e7c: implemented extension move commit! (Ho-Chih) [#840](https://github.com/UC-Davis-molecular-computing/scadnano/pull/840)
- f59049e: Extension commit view works (Ho-Chih) [#840](https://github.com/UC-Davis-molecular-computing/scadnano/pull/840)
- 327f515: bumped version (David Doty) [#844](https://github.com/UC-Davis-molecular-computing/scadnano/pull/844)
- 152d707: Add potential extensions and moving multiple extensions (Edwin Chang) [#840](https://github.com/UC-Davis-molecular-computing/scadnano/pull/840)
- 3c7764f: fix selection box for extension end (sarahayu) [#840](https://github.com/UC-Davis-molecular-computing/scadnano/pull/840)
- 5008b72: Fix end rotation on extension move (Edwin Chang) [#840](https://github.com/UC-Davis-molecular-computing/scadnano/pull/840)
- 944beec: closes [#799](https://github.com/UC-Davis-molecular-computing/scadnano/issues/799): adjust Extension display length and angle by click-dragging free end (Edwin Chang) [#840](https://github.com/UC-Davis-molecular-computing/scadnano/pull/840)
- 80e3d15: Merge branch 'dev' into 799-adjust-extension-display-length-and-angle-by-click-dragging-free-end (Edwin Chang) [#840](https://github.com/UC-Davis-molecular-computing/scadnano/pull/840)
- 3ffbece: Fix compilation error with strand_color (Edwin Chang) [#840](https://github.com/UC-Davis-molecular-computing/scadnano/pull/840)
- 6706c58: rename stuff (sarahayu) [#840](https://github.com/UC-Davis-molecular-computing/scadnano/pull/840)
- 9427933: fix wrong extension offsets on helix move (sarahayu) [#840](https://github.com/UC-Davis-molecular-computing/scadnano/pull/840)

[Changes][v0.17.11]


<a id="v0.17.10"></a>
## [v0.17.10](https://github.com/UC-Davis-molecular-computing/scadnano/releases/tag/v0.17.10) - 2022-12-04

## Commits
- 4243eca: bumped version (David Doty) [#839](https://github.com/UC-Davis-molecular-computing/scadnano/pull/839)
- db0b713: switched github deploy action to use Ubuntu 20.04 instead of 18.04 (David Doty) [#839](https://github.com/UC-Davis-molecular-computing/scadnano/pull/839)
- 57f5d01: closes [#835](https://github.com/UC-Davis-molecular-computing/scadnano/issues/835): option to remove domain/extension/loopout color (David Doty) [#837](https://github.com/UC-Davis-molecular-computing/scadnano/pull/837)
- d591730: closes [#834](https://github.com/UC-Davis-molecular-computing/scadnano/issues/834): helix backbone arrows should be color of Domain if defined (David Doty) [#838](https://github.com/UC-Davis-molecular-computing/scadnano/pull/838)

[Changes][v0.17.10]


<a id="v0.17.9"></a>
## [v0.17.9](https://github.com/UC-Davis-molecular-computing/scadnano/releases/tag/v0.17.9) - 2022-12-04

# Release notes

## Base pair lines
It is common in DNA nanotech figures to draw lines orthogonal to the DNA strand lines representing base pairs. Although this would not help when designing a scadnano design, it would help when making figures. By enabling View --> Base pairs --> Base pair lines:

![image](https://user-images.githubusercontent.com/19274365/205504512-b7cc361f-4537-40d1-be94-b84444787246.png)

Lines between base pairs are drawn. In combination with turning off the view of helices (View --> Helices --> Show main view helices), this makes it easy to make "figure quality" diagrams in scadnano:

![image](https://user-images.githubusercontent.com/19274365/205420502-788a687f-36e7-4814-85c0-084b95cf0c7d.png)


## Domain/Extension/Loopout colors
This is another feature useful for making paper-figure-quality diagrams with scadnano.

Individual `Domain`'s, `Extension`'s, and `Loopout`'s now have a `color` field. If specified, then this overrides the field `Strand.color` in the display. In the following image, the strand's color is blue, which is the color of the bottommost domain (which has no color specified) and is also the color of all the crossovers. Every other domain/extension/loopout has its own custom color specified:

![image](https://user-images.githubusercontent.com/19274365/205503932-8c2c33d0-a113-4d29-8918-2d6d6e804e8e.png)

They can be specified in the Python package, and manually by right-clicking:

![image](https://user-images.githubusercontent.com/19274365/205504624-227d8729-0366-4967-afba-b0d3617ceb54.png)

![image](https://user-images.githubusercontent.com/19274365/205504634-8b013a95-aa1d-4c5e-b861-2e9c117a83c5.png)

![image](https://user-images.githubusercontent.com/19274365/205504647-365b406a-1096-4db2-8e6a-f100efe9992f.png)

Note that although domain/extension/loopout color is optional, strand color is required.


## Select all in helix group
Strands from different helix groups cannot be copied or moved. To make it easier to select all strands in a single group (rather than all strands in the whole design), there is now command "Edit --> Select All in Helix Group" (keyboard Ctrl+Shift+A) that selects all strands in the current helix group.



## Commits
- 220d670: bumped version (David Doty) [#833](https://github.com/UC-Davis-molecular-computing/scadnano/pull/833)
- 07f1cc8: closes [#827](https://github.com/UC-Davis-molecular-computing/scadnano/issues/827): add "select all in current helix group" (Edwin Chang) [#828](https://github.com/UC-Davis-molecular-computing/scadnano/pull/828)
- 0c5b9b6: Remove extra action and add keyboard shortcut (Edwin Chang) [#828](https://github.com/UC-Davis-molecular-computing/scadnano/pull/828)
- e7b0e8b: Add tests for select all strands in helix group (Edwin Chang) [#828](https://github.com/UC-Davis-molecular-computing/scadnano/pull/828)
- 3d9c697: Fixed selection issues for strands in multiple groups (Ho-Chih) [#828](https://github.com/UC-Davis-molecular-computing/scadnano/pull/828)
- 6c41702: closes [#829](https://github.com/UC-Davis-molecular-computing/scadnano/issues/829): Optional base pair lines (David Doty) [#831](https://github.com/UC-Davis-molecular-computing/scadnano/pull/831)
- ffcb86e: added support for displaying domains/loopouts/extensions with optional color field; still need to support setting colors in the web interface (David Doty) [#832](https://github.com/UC-Davis-molecular-computing/scadnano/pull/832)
- 4d1dde0: closes [#796](https://github.com/UC-Davis-molecular-computing/scadnano/issues/796): Domain colors (David Doty) [#832](https://github.com/UC-Davis-molecular-computing/scadnano/pull/832)

[Changes][v0.17.9]


<a id="v0.17.8"></a>
## [v0.17.8](https://github.com/UC-Davis-molecular-computing/scadnano/releases/tag/v0.17.8) - 2022-10-19

Bug fixes.

## Commits
- 0470c1e: Fixed Copy and Pasting on same tab, pasting on others not working (Cesar Alonso Guzman Avina) [#820](https://github.com/UC-Davis-molecular-computing/scadnano/pull/820)
- 82ef8a4: fix int mods not copying (sarahayu) [#820](https://github.com/UC-Davis-molecular-computing/scadnano/pull/820)
- 5596aec: undo tuple to list change (sarahayu) [#820](https://github.com/UC-Davis-molecular-computing/scadnano/pull/820)
- 7ad0d1d: updating system clipboard null check (rishabhmudradi) [#820](https://github.com/UC-Davis-molecular-computing/scadnano/pull/820)
- c1e2445: bumped version (David Doty) [#823](https://github.com/UC-Davis-molecular-computing/scadnano/pull/823)
- fb341cb: Merge branch 'dev' into [#745](https://github.com/UC-Davis-molecular-computing/scadnano/issues/745)-modifications-should-be-copied-with-strand (sarahayu) [#820](https://github.com/UC-Davis-molecular-computing/scadnano/pull/820)
- dfa7430: fixes [#819](https://github.com/UC-Davis-molecular-computing/scadnano/issues/819) change color of warning star for domain name mismatch (Ho-Chih) [#821](https://github.com/UC-Davis-molecular-computing/scadnano/pull/821)
- 52ae6f6: fixes [#817](https://github.com/UC-Davis-molecular-computing/scadnano/issues/817) many editable values in Dialog forms should be existing value of strand/domain/etc., not value entered last time dialog was open (Ho-Chih) [#822](https://github.com/UC-Davis-molecular-computing/scadnano/pull/822)
- b9f5d8d: fixes [#819](https://github.com/UC-Davis-molecular-computing/scadnano/issues/819) change color of warning star for domain name mismatch (Ho-Chih) [#821](https://github.com/UC-Davis-molecular-computing/scadnano/pull/821)
- d94cec4: added tooltips explaining copy/paste/autopaste (David Doty) [#823](https://github.com/UC-Davis-molecular-computing/scadnano/pull/823)
- 53ac49a: change type to iterable and add comment (sarahayu) [#820](https://github.com/UC-Davis-molecular-computing/scadnano/pull/820)
- a0009fb: Update menu.dart (David Doty) [#823](https://github.com/UC-Davis-molecular-computing/scadnano/pull/823)

[Changes][v0.17.8]


<a id="v0.17.7"></a>
## [v0.17.7](https://github.com/UC-Davis-molecular-computing/scadnano/releases/tag/v0.17.7) - 2022-09-30

Fixed bug in setting domain name.

## Commits
- b7b78f0: fixed bug in setting domain name and bumped version (David Doty) [#816](https://github.com/UC-Davis-molecular-computing/scadnano/pull/816)

[Changes][v0.17.7]


<a id="v0.17.6"></a>
## [v0.17.6](https://github.com/UC-Davis-molecular-computing/scadnano/releases/tag/v0.17.6) - 2022-09-30

# Release notes

## Single-stranded extensions
Single-stranded extensions on the end of a strand can now be specified. See [related notes in the Python package](https://github.com/UC-Davis-molecular-computing/scadnano-python-package/issues/2#issuecomment-1150560666).

Like a Loopout, it is single-stranded, so does not occupy a Helix. However, Loopouts always reside between two Domains (which are on a Helix and in general intended to be double-stranded), whereas an Extension is always at the 5' or 3' end of a strand. This is useful for describing toeholds and other single-stranded extensions on the end of a strand, particularly when there is not available space adjacent on the helix to represent it with an unbound Domain, such as the green strand below:

![image](https://user-images.githubusercontent.com/19274365/189194190-0f321122-22ae-40ff-8741-7d9e1b89c8d8.png)

(If there is available space on the Helix, single-stranded extensions can also be represented as Domains on a Helix, such as the left-most Domain of the red strand above.)

Like a Loopout, an Extension has a number of bases that must be specified when creating it.

The displayed length and angle relative to the nearest domain are also configurable:

![image](https://user-images.githubusercontent.com/19274365/189194432-eb7a5504-f691-45fe-9681-8fe7abcc470b.png)

![image](https://user-images.githubusercontent.com/19274365/189194508-038a973c-6fd8-4159-9f87-4fa6f421f751.png)

![image](https://user-images.githubusercontent.com/19274365/189194548-07159931-4e97-417f-afb7-dd1e6fab74bd.png)

They can either be typed in the dialog as shown, or by clicking and dragging the free end of the extension; see [#799](https://github.com/UC-Davis-molecular-computing/scadnano/issues/799).

## Commits
- 5d905fc: Added view component to adjust helix indices (Venkat Bollapragada) [#784](https://github.com/UC-Davis-molecular-computing/scadnano/pull/784)
- 26dd6a0: closes [#36](https://github.com/UC-Davis-molecular-computing/scadnano/issues/36) allow helix index changing in batch (Venkat Bollapragada) [#784](https://github.com/UC-Davis-molecular-computing/scadnano/pull/784)
- 9966f4a: move warning stars from behind insertions (sarahayu) [#785](https://github.com/UC-Davis-molecular-computing/scadnano/pull/785)
- ad730be: replace width with height (sarahayu) [#785](https://github.com/UC-Davis-molecular-computing/scadnano/pull/785)
- 503cd73: add scroll bars and show which index is duplicated (Ho-Chih) [#784](https://github.com/UC-Davis-molecular-computing/scadnano/pull/784)
- 52db830: Add dialog type storage (Edwin Chang) [#805](https://github.com/UC-Davis-molecular-computing/scadnano/pull/805)
- ca0ef7e: added new type of `Substrand` called `Extension` (David Doty) [#800](https://github.com/UC-Davis-molecular-computing/scadnano/pull/800)
- 099e3fc: added `StrandMaker` chained methods for `Extension`'s (David Doty) [#800](https://github.com/UC-Davis-molecular-computing/scadnano/pull/800)
- c849679: got first unit test working for extensions (David Doty) [#800](https://github.com/UC-Davis-molecular-computing/scadnano/pull/800)
- ca94d87: got saved dialog to work with hash key (sarahayu) [#805](https://github.com/UC-Davis-molecular-computing/scadnano/pull/805)
- 1d6c63f: update warning for helix idxs change (sarahayu) [#784](https://github.com/UC-Davis-molecular-computing/scadnano/pull/784)
- 715b902: remove commented code (sarahayu) [#784](https://github.com/UC-Davis-molecular-computing/scadnano/pull/784)
- dbe8b40: implemented all unit tests for extensions (David Doty) [#800](https://github.com/UC-Davis-molecular-computing/scadnano/pull/800)
- e784084: Update extension.dart (David Doty) [#800](https://github.com/UC-Davis-molecular-computing/scadnano/pull/800)
- 4455305: added unit test for reading Extensions in JSON, and changed loopout.length to loopout.num_bases (David Doty) [#800](https://github.com/UC-Davis-molecular-computing/scadnano/pull/800)
- fba16fb: Update extensions_test.dart (David Doty) [#800](https://github.com/UC-Davis-molecular-computing/scadnano/pull/800)
- 041e4c3: got first rendering code working for extensions, and altered select mode to include it (David Doty) [#800](https://github.com/UC-Davis-molecular-computing/scadnano/pull/800)
- 494e97c: got preliminary view of extensions working with correct display length and display angle; no DNAEnds yet (David Doty) [#800](https://github.com/UC-Davis-molecular-computing/scadnano/pull/800)
- 3c96cd2: Update util.dart (David Doty) [#800](https://github.com/UC-Davis-molecular-computing/scadnano/pull/800)
- 279a7bf: added tooltip for extension select mode (David Doty) [#800](https://github.com/UC-Davis-molecular-computing/scadnano/pull/800)
- 88dc2ef: Merge branch 'dev' into 2-extensions-on-end-of-strand (David Doty) [#800](https://github.com/UC-Davis-molecular-computing/scadnano/pull/800)
- 39efde2: Update constants.dart (David Doty) [#800](https://github.com/UC-Davis-molecular-computing/scadnano/pull/800)
- 0141778: Update .gitignore (David Doty) [#800](https://github.com/UC-Davis-molecular-computing/scadnano/pull/800)
- ca9d233: some changes in support of extensions (David Doty) [#800](https://github.com/UC-Davis-molecular-computing/scadnano/pull/800)
- 0fa0c2b: Indicate all source indexes for duplicate helixes. (Venkat Bollapragada) [#784](https://github.com/UC-Davis-molecular-computing/scadnano/pull/784)
- e949fb1: closes [#793](https://github.com/UC-Davis-molecular-computing/scadnano/issues/793) remove Loading... message when program crashes (sarahayu) [#797](https://github.com/UC-Davis-molecular-computing/scadnano/pull/797)
- 515d734: added return type to `create_hash` (David Doty) [#805](https://github.com/UC-Davis-molecular-computing/scadnano/pull/805)
- 430a43b: Merge branch 'dev' into 789-saved-dialog-for-future (sarahayu) [#805](https://github.com/UC-Davis-molecular-computing/scadnano/pull/805)
- afd45f0: Switch from hashing to enum (still broken) (Edwin Chang) [#805](https://github.com/UC-Davis-molecular-computing/scadnano/pull/805)
- 2aa6fd6: saved dialogtype now works (sarahayu) [#805](https://github.com/UC-Davis-molecular-computing/scadnano/pull/805)
- 817a469: updating DialogType (rishabhmudradi) [#805](https://github.com/UC-Davis-molecular-computing/scadnano/pull/805)
- de014f0: Update design_dialog_form.dart (Ho-Chih) [#805](https://github.com/UC-Davis-molecular-computing/scadnano/pull/805)
- 6794f0c: updated DialogTypes (Venkat Bollapragada) [#805](https://github.com/UC-Davis-molecular-computing/scadnano/pull/805)
- 88f120f: changed some names in Dialog to be more precise (David Doty) [#805](https://github.com/UC-Davis-molecular-computing/scadnano/pull/805)
- b18c74e: Update design_dialog_form.dart (David Doty) [#805](https://github.com/UC-Davis-molecular-computing/scadnano/pull/805)
- 5ac033f: Update design_dialog_form.dart (David Doty) [#805](https://github.com/UC-Davis-molecular-computing/scadnano/pull/805)
- 0f6c1d5: Update design_dialog_form.dart (David Doty) [#805](https://github.com/UC-Davis-molecular-computing/scadnano/pull/805)
- 62ba6b2: Update design_dialog_form.dart (David Doty) [#805](https://github.com/UC-Davis-molecular-computing/scadnano/pull/805)
- 2890b4e: Update design_dialog_form.dart (David Doty) [#805](https://github.com/UC-Davis-molecular-computing/scadnano/pull/805)
- 839c9d1: Update design_dialog_form.dart (David Doty) [#805](https://github.com/UC-Davis-molecular-computing/scadnano/pull/805)
- 26ca58d: Update menu_side.dart (David Doty) [#805](https://github.com/UC-Davis-molecular-computing/scadnano/pull/805)
- 6ed6bb3: Update menu_side.dart (David Doty) [#805](https://github.com/UC-Davis-molecular-computing/scadnano/pull/805)
- ec6f3a3: remove saved dialog (sarahayu) [#805](https://github.com/UC-Davis-molecular-computing/scadnano/pull/805)
- 478df80: put DNA end on end of Extension. still need to apply correct rotation (David Doty) [#800](https://github.com/UC-Davis-molecular-computing/scadnano/pull/800)
- d1adb04: got rotations of extension DNAEnds working (David Doty) [#800](https://github.com/UC-Davis-molecular-computing/scadnano/pull/800)
- 8b6d915: Create todo extensions.txt (David Doty) [#800](https://github.com/UC-Davis-molecular-computing/scadnano/pull/800)
- e7a8cff: got extension domain names to display; still need to ensure they are upright depending on display_angle (David Doty) [#800](https://github.com/UC-Davis-molecular-computing/scadnano/pull/800)
- c2bb5e4: fixed extension name display to be right-side up by always drawing extension path from left to right (David Doty) [#800](https://github.com/UC-Davis-molecular-computing/scadnano/pull/800)
- 1d72b50: implemented display of extension lengths (David Doty) [#800](https://github.com/UC-Davis-molecular-computing/scadnano/pull/800)
- c21c592: implemented display DNA sequence on extension (David Doty) [#800](https://github.com/UC-Davis-molecular-computing/scadnano/pull/800)
- d4c7ca5: changed zoom threshold for caching DNA as PNG image from 1 to 0.5 (David Doty) [#800](https://github.com/UC-Davis-molecular-computing/scadnano/pull/800)
- a5bbcf1: updated deletion of domain and end so that it removes adjacent extension as well (David Doty) [#800](https://github.com/UC-Davis-molecular-computing/scadnano/pull/800)
- 1a2ac16: delete selected extensions (David Doty) [#800](https://github.com/UC-Davis-molecular-computing/scadnano/pull/800)
- ba08c8b: select all selects extensions, and selection box and rope select extensions (David Doty) [#800](https://github.com/UC-Davis-molecular-computing/scadnano/pull/800)
- ccaf7cc: implemented context menu for extensions to change name, display length, display angle, and number of bases (David Doty) [#800](https://github.com/UC-Davis-molecular-computing/scadnano/pull/800)
- e07431c: fixed accidental rename of field (David Doty) [#800](https://github.com/UC-Davis-molecular-computing/scadnano/pull/800)
- 246d3bd: implemented displaying 5' and 3' modifications on extensions (David Doty) [#800](https://github.com/UC-Davis-molecular-computing/scadnano/pull/800)
- 66fe619: enable right-click context menu on 5' and 3' end (David Doty) [#800](https://github.com/UC-Davis-molecular-computing/scadnano/pull/800)
- adc6f5e: added "add extension" to strand context menu (David Doty) [#800](https://github.com/UC-Davis-molecular-computing/scadnano/pull/800)
- acab47c: Merge branch 'dev' into 2-extensions-on-end-of-strand (David Doty) [#800](https://github.com/UC-Davis-molecular-computing/scadnano/pull/800)
- 729b25c: fixed unit tests (David Doty) [#800](https://github.com/UC-Davis-molecular-computing/scadnano/pull/800)
- da4dff2: Merge branch '2-extensions-on-end-of-strand' of https://github.com/UC-Davis-molecular-computing/scadnano into 2-extensions-on-end-of-strand (David Doty) [#800](https://github.com/UC-Davis-molecular-computing/scadnano/pull/800)
- 0ac7d29: fixes [#801](https://github.com/UC-Davis-molecular-computing/scadnano/issues/801): fix bug in assigning DNA sequence to strand bound to another strand with an extension (David Doty) [#802](https://github.com/UC-Davis-molecular-computing/scadnano/pull/802)
- 0766ad0: fixes 803: support extensions in oxDNA export (David Doty) [#804](https://github.com/UC-Davis-molecular-computing/scadnano/pull/804)
- 979e64c: Merge branch 'dev' into 789-saved-dialog-for-future (Ho-Chih) [#805](https://github.com/UC-Davis-molecular-computing/scadnano/pull/805)
- 7933fd2: updated new dialog types (Ho-Chih) [#805](https://github.com/UC-Davis-molecular-computing/scadnano/pull/805)
- 0d1f161: Add more dialog types (Edwin Chang) [#805](https://github.com/UC-Davis-molecular-computing/scadnano/pull/805)
- c3ccea8: closes [#789](https://github.com/UC-Davis-molecular-computing/scadnano/issues/789) save dialog for future (Ho-Chih) [#805](https://github.com/UC-Davis-molecular-computing/scadnano/pull/805)
- 0693bdb: add callback to check add extension dialog items (sarahayu) [#805](https://github.com/UC-Davis-molecular-computing/scadnano/pull/805)
- 068029a: Add use_saved_response for dialogs (Edwin Chang) [#805](https://github.com/UC-Davis-molecular-computing/scadnano/pull/805)
- 706ea28: closes [#807](https://github.com/UC-Davis-molecular-computing/scadnano/issues/807): Add option to disable PNG caching for DNA sequences (Edwin Chang) [#808](https://github.com/UC-Davis-molecular-computing/scadnano/pull/808)
- 61de27e: added more detailed tooltip explanation of option to disable PNG caching (David Doty) [#808](https://github.com/UC-Davis-molecular-computing/scadnano/pull/808)
- 248587b: changed name of ui_state.disable_png_cache_until_action_completes to export_svg_action_delayed_for_png_cache, and changed its type from generic Action to ExportSvg, and same with associated variables and props (David Doty) [#808](https://github.com/UC-Davis-molecular-computing/scadnano/pull/808)
- 9e733f9: Update app.dart (David Doty) [#813](https://github.com/UC-Davis-molecular-computing/scadnano/pull/813)
- c019c24: Changed names and fixed compilation error (Ho-Chih) [#808](https://github.com/UC-Davis-molecular-computing/scadnano/pull/808)
- 4200ada: Update reducer_test.dart (Ho-Chih) [#808](https://github.com/UC-Davis-molecular-computing/scadnano/pull/808)
- b12203b: fixed incorrect helix coordinates (Ho-Chih) [#812](https://github.com/UC-Davis-molecular-computing/scadnano/pull/812)
- acbd544: fixes [#811](https://github.com/UC-Davis-molecular-computing/scadnano/issues/811) fix oxDNA export bug with incorrect helix coordinates in 3D (Ho-Chih) [#812](https://github.com/UC-Davis-molecular-computing/scadnano/pull/812)
- 7d98b3c: bumped version (David Doty) [#813](https://github.com/UC-Davis-molecular-computing/scadnano/pull/813)

[Changes][v0.17.6]


<a id="v0.17.5"></a>
## [v0.17.5](https://github.com/UC-Davis-molecular-computing/scadnano/releases/tag/v0.17.5) - 2022-08-17

Mostly bug fixes.

One new feature is the ability to export to cadnano with no whitespaces, which is required to import into Cando.

## Commits
- 214284f: Update constants.dart (David Doty) [#795](https://github.com/UC-Davis-molecular-computing/scadnano/pull/795)
- 7bb211c: added link in Export menu to cadnano export constraints (David Doty) [#795](https://github.com/UC-Davis-molecular-computing/scadnano/pull/795)
- 0acd9ce: closes [#764](https://github.com/UC-Davis-molecular-computing/scadnano/issues/764): option to export cadnano with no whitespaces (David Doty) [#765](https://github.com/UC-Davis-molecular-computing/scadnano/pull/765)
- 4eb0556: fixes [#761](https://github.com/UC-Davis-molecular-computing/scadnano/issues/761): undo "inline insertions/deletions" should undo setting of helix tick marks (David Doty) [#767](https://github.com/UC-Davis-molecular-computing/scadnano/pull/767)
- 2fbaae2: changed `Design.strand` method name to `Design.draw_strand` (David Doty) [#767](https://github.com/UC-Davis-molecular-computing/scadnano/pull/767)
- 3ecf540: added unit tests for inline insertions/deletions (David Doty) [#767](https://github.com/UC-Davis-molecular-computing/scadnano/pull/767)
- 4fe514d: Update app_ui_state_reducer.dart (David Doty) [#795](https://github.com/UC-Davis-molecular-computing/scadnano/pull/795)
- 5f558f6: fix rope select (sarahayu) [#775](https://github.com/UC-Davis-molecular-computing/scadnano/pull/775)
- 2b6370f: Update CONTRIBUTING.md (David Doty) [#795](https://github.com/UC-Davis-molecular-computing/scadnano/pull/795)
- 461e5cb: Update CONTRIBUTING.md (David Doty) [#795](https://github.com/UC-Davis-molecular-computing/scadnano/pull/795)
- 800bd42: Update CONTRIBUTING.md (David Doty) [#795](https://github.com/UC-Davis-molecular-computing/scadnano/pull/795)
- e9d287c: Update CONTRIBUTING.md (David Doty) [#795](https://github.com/UC-Davis-molecular-computing/scadnano/pull/795)
- da423e3: Update README.md (David Doty) [#795](https://github.com/UC-Davis-molecular-computing/scadnano/pull/795)
- 5f3cbd7: Update README.md (David Doty) [#795](https://github.com/UC-Davis-molecular-computing/scadnano/pull/795)
- 3c22006: Update README.md (David Doty) [#795](https://github.com/UC-Davis-molecular-computing/scadnano/pull/795)
- 6b730cf: close [#770](https://github.com/UC-Davis-molecular-computing/scadnano/issues/770) autopaste Edit menu item (Ho-Chih) [#773](https://github.com/UC-Davis-molecular-computing/scadnano/pull/773)
- 824d1be: fix format (Ho-Chih) [#773](https://github.com/UC-Davis-molecular-computing/scadnano/pull/773)
- 353e0d9: fix [#768](https://github.com/UC-Davis-molecular-computing/scadnano/issues/768): Rope select does not select correct points on switching to new design (sarahayu) [#775](https://github.com/UC-Davis-molecular-computing/scadnano/pull/775)
- 547f2e9: add comments (sarahayu) [#775](https://github.com/UC-Davis-molecular-computing/scadnano/pull/775)
- 9058dd6: removed copied function (Ho-Chih) [#773](https://github.com/UC-Davis-molecular-computing/scadnano/pull/773)
- 6a703a3: close [#779](https://github.com/UC-Davis-molecular-computing/scadnano/issues/779) update CONTRIBUTING document to indicate how to install prior version of Dart (Venkat Bollapragada) [#780](https://github.com/UC-Davis-molecular-computing/scadnano/pull/780)
- 2a826ed: added steps to directly install dart 2.13 (Ho-Chih) [#780](https://github.com/UC-Davis-molecular-computing/scadnano/pull/780)
- 31ee4bf: Add instructions for multiple operating systems (Edwin Chang) [#780](https://github.com/UC-Davis-molecular-computing/scadnano/pull/780)
- c0ffaa4: Resolve merge conflicts (Edwin Chang) [#780](https://github.com/UC-Davis-molecular-computing/scadnano/pull/780)
- a08b0ef: closes [#771](https://github.com/UC-Davis-molecular-computing/scadnano/issues/771) warn on unpaired deletion/insertion (Edwin Chang) [#782](https://github.com/UC-Davis-molecular-computing/scadnano/pull/782)
- ea4ecfd: rename and add functions (sarahayu) [#782](https://github.com/UC-Davis-molecular-computing/scadnano/pull/782)
- 8449a78: fix dna sequence bug (rishabhmudradi) [#782](https://github.com/UC-Davis-molecular-computing/scadnano/pull/782)
- 777ce5e: rename to mismatch to unpairs and warning star (sarahayu) [#782](https://github.com/UC-Davis-molecular-computing/scadnano/pull/782)
- 927db62: undo rec deprecated list init (sarahayu) [#782](https://github.com/UC-Davis-molecular-computing/scadnano/pull/782)
- 44a4aeb: moved warnings in View menu to their own submenu (David Doty) [#795](https://github.com/UC-Davis-molecular-computing/scadnano/pull/795)
- 5ebdb13: Update CONTRIBUTING.md (David Doty) [#795](https://github.com/UC-Davis-molecular-computing/scadnano/pull/795)
- 3f75962: Update README.md (Dave Doty) [#795](https://github.com/UC-Davis-molecular-computing/scadnano/pull/795)
- df06cc1: fixes [#783](https://github.com/UC-Davis-molecular-computing/scadnano/issues/783): strands/other objects should show shadow style on hover when first loading (Edwin Chang) [#790](https://github.com/UC-Davis-molecular-computing/scadnano/pull/790)
- 57f147e: fixed oxDNA export bug on normal vector for loopouts (David Doty) [#795](https://github.com/UC-Davis-molecular-computing/scadnano/pull/795)
- 88558c1: Update oxdna_export.dart (David Doty) [#795](https://github.com/UC-Davis-molecular-computing/scadnano/pull/795)
- db0bfc0: bumped version (David Doty) [#795](https://github.com/UC-Davis-molecular-computing/scadnano/pull/795)

[Changes][v0.17.5]


<a id="v0.17.4"></a>
## [v0.17.4](https://github.com/UC-Davis-molecular-computing/scadnano/releases/tag/v0.17.4) - 2022-04-06

Updated to Google Analytics 4.

Accidentally bumped the version twice, so there's no v0.17.3.

## Commits
- a2f2a5d: bumped version (David Doty) [#762](https://github.com/UC-Davis-molecular-computing/scadnano/pull/762)
- 51e7c79: changed default to apply helix changes to all helices instead of only the one that was right-clicked (David Doty) [#762](https://github.com/UC-Davis-molecular-computing/scadnano/pull/762)
- 6abb7c8: added Google Analytics 4 property code to index.html (David Doty) [#762](https://github.com/UC-Davis-molecular-computing/scadnano/pull/762)
- 0aae041: changed Google Analytics 4 tag (David Doty) [#762](https://github.com/UC-Davis-molecular-computing/scadnano/pull/762)
- 1980cd3: bumped version (David Doty) [#762](https://github.com/UC-Davis-molecular-computing/scadnano/pull/762)

[Changes][v0.17.4]


<a id="v0.17.2"></a>
## [v0.17.2](https://github.com/UC-Davis-molecular-computing/scadnano/releases/tag/v0.17.2) - 2022-03-22

Some minor feature updates; see linked issues in commit messages below for details.

## Commits
- b35d57f: initial loading dialog (rishabhmudradi) [#755](https://github.com/UC-Davis-molecular-computing/scadnano/pull/755)
- ef91246: adding two actions to show and hide dialog (rishabhmudradi) [#755](https://github.com/UC-Davis-molecular-computing/scadnano/pull/755)
- c820903: add delay to loaddnafile to allow loading dialog to appear (sarahayu) [#755](https://github.com/UC-Davis-molecular-computing/scadnano/pull/755)
- 06dfd16: increase delay and add pulse effect (sarahayu) [#755](https://github.com/UC-Davis-molecular-computing/scadnano/pull/755)
- c67896b: Closes [#712](https://github.com/UC-Davis-molecular-computing/scadnano/issues/712); Undo/redo give indication of what will be undone/redone ([#752](https://github.com/UC-Davis-molecular-computing/scadnano/issues/752)) (Benjamin Lee) [#752](https://github.com/UC-Davis-molecular-computing/scadnano/pull/752)
- 1e33030: closes [#731](https://github.com/UC-Davis-molecular-computing/scadnano/issues/731): show loading dialog when loading design (sarahayu) [#755](https://github.com/UC-Davis-molecular-computing/scadnano/pull/755)
- 9907c82: Merge branch 'dev' into show-loading-dialog-when-loading-design-[#731](https://github.com/UC-Davis-molecular-computing/scadnano/issues/731) (sarahayu) [#755](https://github.com/UC-Davis-molecular-computing/scadnano/pull/755)
- 062062d: fixes [#751](https://github.com/UC-Davis-molecular-computing/scadnano/issues/751): Fix copy paste preview for strand with loopout (sarahayu) [#756](https://github.com/UC-Davis-molecular-computing/scadnano/pull/756)
- b6ad6c9: Fixes [#492](https://github.com/UC-Davis-molecular-computing/scadnano/issues/492); Refactor Dart data model: store DNA sequence in domains and loopouts, rather in strand ([#754](https://github.com/UC-Davis-molecular-computing/scadnano/issues/754)) (Benjamin Lee) [#754](https://github.com/UC-Davis-molecular-computing/scadnano/pull/754)
- 72fd2be: Update tutorial.md (David Doty) [#759](https://github.com/UC-Davis-molecular-computing/scadnano/pull/759)
- d212c69: Update tutorial.md (David Doty) [#759](https://github.com/UC-Davis-molecular-computing/scadnano/pull/759)
- f8816f2: fixes [#750](https://github.com/UC-Davis-molecular-computing/scadnano/issues/750): move submenus up if they go off the bottom of the page (sarahayu) [#758](https://github.com/UC-Davis-molecular-computing/scadnano/pull/758)
- 9276b58: add comments (sarahayu) [#755](https://github.com/UC-Davis-molecular-computing/scadnano/pull/755)
- dfa6274: swapped two autofit submenu options (David Doty) [#759](https://github.com/UC-Davis-molecular-computing/scadnano/pull/759)
- 9134550: bumped version (David Doty) [#759](https://github.com/UC-Davis-molecular-computing/scadnano/pull/759)

[Changes][v0.17.2]


<a id="v0.17.1"></a>
## [v0.17.1](https://github.com/UC-Davis-molecular-computing/scadnano/releases/tag/v0.17.1) - 2022-02-18

# Release notes

## Modification display text can be arbitrary Unicode characters

This isn't really a new feature; it was always the case. But it's worth pointing out that it is useful since Unicode has such a variety of symbols. For instance, here's unicode characters for a [glowing star](https://unicode-table.com/en/1F31F/) and [medium black circle](https://unicode-table.com/en/26AB/) to represent a fluorophore and quencher:

<img width=300 src="https://user-images.githubusercontent.com/19274365/154812623-9f8b2443-998e-4a63-8616-527f26167705.png"> <img width=300 src="https://user-images.githubusercontent.com/19274365/154812651-c0f4f425-e5a6-4036-adb2-d6e7fded627d.png">

![image](https://user-images.githubusercontent.com/19274365/154812471-7bb39738-c30f-48f5-b5c0-33f5fcbe66ac.png)


## Change modification connector length

You can now change the length of the modification connector. The connector is drawn like a hydrocarbon chain with a default of 4 links:

![image](https://user-images.githubusercontent.com/19274365/151944535-37739dbc-7a61-4d59-90b3-7e713bf0a325.png)

You can now edit the length:

<img width=300 src="https://user-images.githubusercontent.com/19274365/151944581-5a8d5988-bd2a-406d-b4d1-8434f40cd887.png">


This is especially helpful to display modifications close to each other on a helix without their text overlapping:

![image](https://user-images.githubusercontent.com/19274365/151944658-93bf0187-a583-4ea6-a380-e9cbb734855d.png)



## Autofit added to View menu

The View&rarr;Autofit submenu now has an "Autofit" option, which can center the design. Starting with a design like this:

![image](https://user-images.githubusercontent.com/19274365/154707675-02273ca8-27d9-4bd3-8b2b-b6beffd4bbaf.png)

Clicking "View&rarr;Autofit&rarr;Autofit current design" changes the zoom and translation to fit it just in the window:

![image](https://user-images.githubusercontent.com/19274365/154708088-1d21d5a1-5152-45ab-b00b-97904d2411c2.png)



## Disable display of helices in main view

Go to View&rarr;Helices&rarr;Show main view helices:

<img width=500 src="https://user-images.githubusercontent.com/19274365/152549923-f1eb3d43-69c7-432a-972b-cbe388621596.png">

Toggling it will turn off all view elements associated with helices, such as tick marks, helix circles with indices, major tick numbers, etc:

### Before:

![image](https://user-images.githubusercontent.com/19274365/152550136-960ebba3-8fee-44d4-b579-08c9f175d226.png)

### After:

![image](https://user-images.githubusercontent.com/19274365/152550185-afddfdc7-3f10-4263-af1e-6975af04a036.png)





## Reset local settings

The File menu now has an option "Reset local settings". This will delete all settings stored in the browser, including the stored design, and reset scadnano to its original settings:

![image](https://user-images.githubusercontent.com/19274365/154708366-2502d46b-e280-4a83-985f-b1ad6efb7539.png)

**NOTE:** If you need to reset local settings due to some design that is causing a bug, but the bug is preventing scadnano from loading and displaying the menu, here is how you can manually delete the local settings:

In your browser, open Developer Tools. This is Ctrl+Shift+I in Chrome and Firefox. It should also be accessible from your browser's menu, in Chrome:

<img width=500 src="https://user-images.githubusercontent.com/19274365/154977295-4f509ea0-cd61-4343-ac17-f7af2f757be9.png">

In Firefox:

<img width=300 src="https://user-images.githubusercontent.com/19274365/154977550-9ab8c0b9-074c-4f83-ad1a-2328df0b7f74.png">

In Chrome, click on Application&rarr;Local Storage&rarr;`https://scadnano.org`

<img width=400 src="https://user-images.githubusercontent.com/19274365/154977942-e0668f7f-455e-450d-9fdf-92c62af75efa.png">

In Firefox, click on Storage&rarr;Local Storage&rarr;`https://scadnano.org`

<img width=400 src="https://user-images.githubusercontent.com/19274365/154978395-cfc53f6c-b7b1-40ba-ac2e-044b83392415.png">

Delete the key `scadnano:design` to remove the stored design. Delete the key `scadnano:app_ui_state_storables` to reset other local settings.



## Commits
- d934bc2: fixes [#681](https://github.com/UC-Davis-molecular-computing/scadnano/issues/681): merging strands should keep at least one existing name (Cesar Alonso Guzman Avina) [#741](https://github.com/UC-Davis-molecular-computing/scadnano/pull/741)
- 46398ac: changed variable names strand_from and strand_to to strand_3p and strand_5p to be consistent with naming convention in ligate reducer (and be more unambiguous about what it means) (David Doty) [#741](https://github.com/UC-Davis-molecular-computing/scadnano/pull/741)
- dc6fc13: Update nick_ligate_join_by_crossover_reducers.dart (David Doty) [#741](https://github.com/UC-Davis-molecular-computing/scadnano/pull/741)
- 3bc9561: renamed more strand variables in ligate and crossover join reducer to match convention, and changed convention of order of strand parameters to `join_two_strands_with_substrands` (David Doty) [#741](https://github.com/UC-Davis-molecular-computing/scadnano/pull/741)
- 1b6d613: added naming behavior for nicked/deleted crossover/deleted domain as well as added naming behavior for ligate/crossovers (Cesar Alonso Guzman Avina) [#741](https://github.com/UC-Davis-molecular-computing/scadnano/pull/741)
- 5ac76ef: Fixes [#697](https://github.com/UC-Davis-molecular-computing/scadnano/issues/697); fix JSON encoding warning on startup (Benjamin Lee) [#704](https://github.com/UC-Davis-molecular-computing/scadnano/pull/704)
- d4f5244: closes [#709](https://github.com/UC-Davis-molecular-computing/scadnano/issues/709); in DNA sequence assignment, disable "warn if assigning different sequence to bound strand" checkbox when "assign complement to bound strands" is unchecked (David Doty) [#710](https://github.com/UC-Davis-molecular-computing/scadnano/pull/710)
- dd318c8: closes [#711](https://github.com/UC-Davis-molecular-computing/scadnano/issues/711): remember previously chosen M13 rotation in Assign DNA sequence dialog (David Doty) [#713](https://github.com/UC-Davis-molecular-computing/scadnano/pull/713)
- 5f44b9c: Added new unit test file for strand naming behavior when ligating and nicking (Cesar Alonso Guzman Avina) [#741](https://github.com/UC-Davis-molecular-computing/scadnano/pull/741)
- 1b2e320: Added autofit submenu, with the new 'autofit current design' option and fixed autofit behavior (Cesar Alonso Guzman Avina) [#742](https://github.com/UC-Davis-molecular-computing/scadnano/pull/742)
- 929be7f: closes [#715](https://github.com/UC-Davis-molecular-computing/scadnano/issues/715): assign DNA sequence dialog should state p7249 instead of p7429 (David Doty)
- 3460729: Fixes [#650](https://github.com/UC-Davis-molecular-computing/scadnano/issues/650); move svg position of helices out of design and into app state ([#703](https://github.com/UC-Davis-molecular-computing/scadnano/issues/703)) (Benjamin Lee) [#703](https://github.com/UC-Davis-molecular-computing/scadnano/pull/703)
- 3651532: changed tooltip for View --> Invert y-axis (David Doty)
- c5077c1: Fixes [#668](https://github.com/UC-Davis-molecular-computing/scadnano/issues/668); fix crash error when deselecting strand while strands from multiple helix groups are selected ([#720](https://github.com/UC-Davis-molecular-computing/scadnano/issues/720)) (Benjamin Lee) [#720](https://github.com/UC-Davis-molecular-computing/scadnano/pull/720)
- 155dfa2: changed "Set helix coordinates based on crossovers" tooltip to explain why it is disabled if it is. (David Doty)
- 7587bc7: basic ligate unit tests with scaffolds (Cesar Alonso Guzman Avina) [#741](https://github.com/UC-Davis-molecular-computing/scadnano/pull/741)
- 16a36ee: closes [#719](https://github.com/UC-Davis-molecular-computing/scadnano/issues/719): add "reset local settings" button (rishabhmudradi) [#723](https://github.com/UC-Davis-molecular-computing/scadnano/pull/723)
- 1104584: add tests for checking name property after ligating and adding crossovers to same type strands (sarahayu) [#741](https://github.com/UC-Davis-molecular-computing/scadnano/pull/741)
- feffe7b: crossover and ligate unit tests for nullable strands (rishabhmudradi) [#741](https://github.com/UC-Davis-molecular-computing/scadnano/pull/741)
- cf86bda: refactored const containing message displayed when there's no design (David Doty) [#749](https://github.com/UC-Davis-molecular-computing/scadnano/pull/749)
- 81b49fd: Update design_main_domain_moving.dart (David Doty) [#726](https://github.com/UC-Davis-molecular-computing/scadnano/pull/726)
- f3477d8: turned off Redux Devtools (David Doty) [#726](https://github.com/UC-Davis-molecular-computing/scadnano/pull/726)
- 427dfd7: added comments clarifying difference between in_bounds and is_allowable for moving strands and domains (David Doty) [#726](https://github.com/UC-Davis-molecular-computing/scadnano/pull/726)
- 2f2c2d0: fixes [#722](https://github.com/UC-Davis-molecular-computing/scadnano/issues/722): moving domain should be disallowed if overlapping another domain (David Doty) [#726](https://github.com/UC-Davis-molecular-computing/scadnano/pull/726)
- d2d2fbe: fixes [#717](https://github.com/UC-Davis-molecular-computing/scadnano/issues/717): Disable drawing of strands when connecting a crossover (David Doty) [#727](https://github.com/UC-Davis-molecular-computing/scadnano/pull/727)
- 17991c1: fixes [#725](https://github.com/UC-Davis-molecular-computing/scadnano/issues/725): moved domains should be reselected after move (David Doty) [#728](https://github.com/UC-Davis-molecular-computing/scadnano/pull/728)
- d6f4c39: refactored PotentialCrossover to use Address field (David Doty) [#749](https://github.com/UC-Davis-molecular-computing/scadnano/pull/749)
- 105fb9d: closes [#716](https://github.com/UC-Davis-molecular-computing/scadnano/issues/716): drag crossover/loopout from end of one domain to another (David Doty) [#729](https://github.com/UC-Davis-molecular-computing/scadnano/pull/729)
- 17cb96a: fixing generic type error in Strand.loopouts getter (David Doty) [#729](https://github.com/UC-Davis-molecular-computing/scadnano/pull/729)
- 3a54fee: fixed generic type error in Strand.crossovers getter (David Doty) [#729](https://github.com/UC-Davis-molecular-computing/scadnano/pull/729)
- 93fa987: fixed bug in displaying moving domains, where they were only be displayed on the original helix even if the cursor moved to a new helix (David Doty) [#749](https://github.com/UC-Davis-molecular-computing/scadnano/pull/749)
- a5a54a7: fixed bug with displaying strand and domain names where the React components were not being passed the helix svg positions causing a crash (David Doty) [#749](https://github.com/UC-Davis-molecular-computing/scadnano/pull/749)
- 6be2d47: closes [#733](https://github.com/UC-Davis-molecular-computing/scadnano/issues/733): right click on strand name or domain name brings up strand context menu (David Doty) [#734](https://github.com/UC-Davis-molecular-computing/scadnano/pull/734)
- 2ae16a4: fixes [#732](https://github.com/UC-Davis-molecular-computing/scadnano/issues/732): fix bug where copy/paste strands breaks when helix counts/indices are not sufficient in destination design (David Doty) [#735](https://github.com/UC-Davis-molecular-computing/scadnano/pull/735)
- 967dba1: fixes [#732](https://github.com/UC-Davis-molecular-computing/scadnano/issues/732): fix bug where copy/paste strands breaks when helix counts/indices are not sufficient in destination design (last commit only fixed some special cases)) (David Doty) [#735](https://github.com/UC-Davis-molecular-computing/scadnano/pull/735)
- 902bea2: Fixes [#706](https://github.com/UC-Davis-molecular-computing/scadnano/issues/706); Update dependencies and Dart SDK in workflows ([#730](https://github.com/UC-Davis-molecular-computing/scadnano/issues/730)) (Benjamin Lee) [#730](https://github.com/UC-Davis-molecular-computing/scadnano/pull/730)
- e0ec0af: added option to set max offset of every helices based on largest-offset domain on any helix, and fixed crash bug in setting this for helices with no domains (David Doty) [#736](https://github.com/UC-Davis-molecular-computing/scadnano/pull/736)
- dbac38a: Closes [#686](https://github.com/UC-Davis-molecular-computing/scadnano/issues/686); Don't run unit tests on draft/incomplete PRs ([#737](https://github.com/UC-Davis-molecular-computing/scadnano/issues/737)) (Benjamin Lee) [#737](https://github.com/UC-Davis-molecular-computing/scadnano/pull/737)
- c556814: Create pull_request_template.md ([#738](https://github.com/UC-Davis-molecular-computing/scadnano/issues/738)) (Benjamin Lee) [#738](https://github.com/UC-Davis-molecular-computing/scadnano/pull/738)
- ac26f5c: fixed case-sensitivity bug in checking file extension (David Doty) [#749](https://github.com/UC-Davis-molecular-computing/scadnano/pull/749)
- 2f8fc6d: initial middleware implementation (rishabhmudradi) [#723](https://github.com/UC-Davis-molecular-computing/scadnano/pull/723)
- 0be2ca1: removing '.g' import (rishabhmudradi) [#723](https://github.com/UC-Davis-molecular-computing/scadnano/pull/723)
- 02936f2: fixes [#707](https://github.com/UC-Davis-molecular-computing/scadnano/issues/707): autofit in View menu (rishabhmudradi) [#742](https://github.com/UC-Davis-molecular-computing/scadnano/pull/742)
- 83d6c74: Update menu.dart (David Doty) [#742](https://github.com/UC-Davis-molecular-computing/scadnano/pull/742)
- e496476: Merge branch 'dev' into [#681](https://github.com/UC-Davis-molecular-computing/scadnano/issues/681)-merging-strands-should-keep-at-least-one-existing-name (David Doty) [#741](https://github.com/UC-Davis-molecular-computing/scadnano/pull/741)
- 8feabf4: fixes [#743](https://github.com/UC-Davis-molecular-computing/scadnano/issues/743): change length of modification "connector" (David Doty) [#744](https://github.com/UC-Davis-molecular-computing/scadnano/pull/744)
- 438ef0a: fix bug where 'stap_loop' key was used instead of 'stapLoop' in cadnano export (David Doty) [#749](https://github.com/UC-Davis-molecular-computing/scadnano/pull/749)
- 696601c: Update load_dna_file_reducer.dart (David Doty) [#749](https://github.com/UC-Davis-molecular-computing/scadnano/pull/749)
- 4172cd2: fixes bug in cadnano import when crossover connects two ends on same helix (David Doty) [#749](https://github.com/UC-Davis-molecular-computing/scadnano/pull/749)
- 6aa0db1: closes [#746](https://github.com/UC-Davis-molecular-computing/scadnano/issues/746): disable display of helices in main view (David Doty) [#747](https://github.com/UC-Davis-molecular-computing/scadnano/pull/747)
- 1e2d52a: re-arranged show/hide options dealing with helices into their own submenu of the View menu (David Doty) [#747](https://github.com/UC-Davis-molecular-computing/scadnano/pull/747)
- 9b82855: fixed crash bug in displaying only selected helices (David Doty) [#747](https://github.com/UC-Davis-molecular-computing/scadnano/pull/747)
- 67414ad: Merge branch 'dev' into add-reset-local-settings-button-[#719](https://github.com/UC-Davis-molecular-computing/scadnano/issues/719) (Rishabh Mudradi) [#723](https://github.com/UC-Davis-molecular-computing/scadnano/pull/723)
- 47d11f9: connector length in "add modification" is updated to be most recently used length instead of 4 (David Doty) [#749](https://github.com/UC-Davis-molecular-computing/scadnano/pull/749)
- 13a35be: Merge branch 'dev' into [#707](https://github.com/UC-Davis-molecular-computing/scadnano/issues/707)-autofit-in-View-menu (Rishabh Mudradi) [#742](https://github.com/UC-Davis-molecular-computing/scadnano/pull/742)
- 527d47c: changed comments around ResetLocalStorage action and added confirmation prompt for the user if they click "Reset local settings" (David Doty) [#723](https://github.com/UC-Davis-molecular-computing/scadnano/pull/723)
- 50b95c7: bumped version (David Doty) [#749](https://github.com/UC-Davis-molecular-computing/scadnano/pull/749)

[Changes][v0.17.1]


<a id="v0.17.0"></a>
## [v0.17.0](https://github.com/UC-Davis-molecular-computing/scadnano/releases/tag/v0.17.0) - 2021-12-16

This is a fairly hefty release with many features and bug fixes, including one breaking change related to oxDNA export.

## Fix Pitch Angle on oxDNA Export

**Note:** This is a breaking change since it changes how oxDNA export is defined. If you were using oxDNA export before, you will have to change some helix angles (pitch and yaw) to create the same oxDNA output that was previously generated.

Previously, scadnano interpreted the pitch angle as a clockwise rotation in the Y-Z plane, following SVG convention. For example, the following design has a helix group (containing helix 1) with pitch=45 (clockwise, away from the single strand on helix 0):

![image](https://user-images.githubusercontent.com/19274365/140661971-de0ef47d-e112-464c-b49c-34003d7b43c9.png)

Previously, exporting to oxDNA rotates the helix in the opposite direction (counter-clockwise, towards the single strand on helix 0). Now, exporting to oxDNA rotates the helix in the same direction as in scadnano:

| Old  | New |
| ------------- | ------------- |
|  <img src="https://user-images.githubusercontent.com/19274365/140661970-f1d2367a-7adb-4bd1-aa71-9cc290226dac.png" alt="drawing" width="400"/>  |  <img src="https://user-images.githubusercontent.com/31255679/145515095-ea0398b3-4e2a-41a8-8899-24b2c7ed5bee.png" alt="drawing" width="400"/> |
## Move Selected Helices to Group

Users can now move selected helices to another helix group by right clicking on selected helices and clicking "set group."

![move_helices_to_other_group](https://user-images.githubusercontent.com/31255679/144955152-adf27475-b75d-4d4a-a272-95f196d4dd1a.gif)


## Edit Strand IDT Fields 

[IDT fields](https://scadnano-python-package.readthedocs.io/en/latest/#scadnano.IDTFields) of a strand enable one to specify options for ordering strands from the DNA synthesis company [IDT](https://www.idtdna.com/), which are used when doing Export&rarr;DNA sequences and selecting one of the IDT formats. 

Previously, IDT fields could only be edited in the [Python scripting library](https://scadnano-python-package.readthedocs.io/en/latest/#scadnano.Strand.idt) or manually in the `.sc` file. Now, scadnano provides an interface to enable users to edit IDT fields. Right click on any strand and click "edit idt fields" to open the edit IDT menu.

![image](https://user-images.githubusercontent.com/31255679/144956561-d7ede69c-924b-4971-9805-9ad8c90cefcb.png)

## Display Axis Arrows in Main View and Side View 

The main view and side view now displays the axis arrows, which makes it easier to keep track of the axis especially when "invert y axis" is selected.

![image](https://user-images.githubusercontent.com/31255679/144961391-cfac4331-c9f6-415a-a6cc-18e875c34915.png)

The colors of the axis arrows match that of [oxView](https://sulcgroup.github.io/oxdna-viewer/), which helps when viewing a structure in both scadnano and oxView. Unfortunately the default orientation in oxView is reflected both horizontally and vertically compared to the main view of scadnano, but by rotating the view in oxView until the arrows match that displayed in the scadnano main view, the orientations can be made the same.

The axis arrow display can be toggled through the View menu.


## New Edit Mode/Selection Mode UI

The Edit Mode and Selection Mode UI now features icons instead of text, which takes up less horizontal room on the screen. 

| Old  | New |
| ------------- | ------------- |
| ![image](https://user-images.githubusercontent.com/31255679/144961775-66796117-a3f4-43a6-b29b-c2d54617e5b6.png)  | ![image](https://user-images.githubusercontent.com/31255679/144961861-a596416f-1005-4890-b779-5ad98b2fb626.png) |

The previous text is still viewable by hovering over the icon.

In addition, to create more screen space for viewing a design, these menus can now be hidden by clicking on the toggle (bottom left of the screenshot).

## Enable oxDNA Export for Only Selected Strands

Users now have the option to export only selected strands in oxDNA export. This is useful for exporting just a piece of a larger design, for instance a single design that contains many structures.


## Commits
- 9b3f832: added reversed domain names (Cesar Alonso Guzman Avina) [#631](https://github.com/UC-Davis-molecular-computing/scadnano/pull/631)
- 30bea3e: creating test file (rishabhmudradi) [#631](https://github.com/UC-Davis-molecular-computing/scadnano/pull/631)
- 73473d3: updating test file (rishabhmudradi) [#631](https://github.com/UC-Davis-molecular-computing/scadnano/pull/631)
- 42511e5: Update domain_label_move_test.dart (Cesar Alonso Guzman Avina) [#631](https://github.com/UC-Davis-molecular-computing/scadnano/pull/631)
- 78a557e: Added AssertionError when view_order_of_helix is null (Cesar Alonso Guzman Avina) [#631](https://github.com/UC-Davis-molecular-computing/scadnano/pull/631)
- 17713bc: moved assign/remove dna tests into assign_dna_unit_test, updated tests to use chain design methods, and added a test for assigning dna complement from bound strands (Cesar Alonso Guzman Avina) [#635](https://github.com/UC-Davis-molecular-computing/scadnano/pull/635)
- e9fb271: Added basic insertion unit test (Cesar Alonso Guzman Avina) [#635](https://github.com/UC-Davis-molecular-computing/scadnano/pull/635)
- 8d98555: added unit tests for insertions and deletions (Cesar Alonso Guzman Avina) [#635](https://github.com/UC-Davis-molecular-computing/scadnano/pull/635)
- 4a26915: ported tests from python library to dart for assigning dna (Cesar Alonso Guzman Avina) [#635](https://github.com/UC-Davis-molecular-computing/scadnano/pull/635)
- 1142361: closes [#467](https://github.com/UC-Davis-molecular-computing/scadnano/issues/467): domain labels move when switching orientation of strand (Cesar Alonso Guzman Avina) [#631](https://github.com/UC-Davis-molecular-computing/scadnano/pull/631)
- 8f332b0: porting more tests from python into dart (rishabhmudradi) [#635](https://github.com/UC-Davis-molecular-computing/scadnano/pull/635)
- 556abdd: ported more AssignDNA tests from python (Cesar Alonso Guzman Avina) [#635](https://github.com/UC-Davis-molecular-computing/scadnano/pull/635)
- 84b80d0: finish adding remaining test cases from scadnano python (sarahayu) [#635](https://github.com/UC-Davis-molecular-computing/scadnano/pull/635)
- 1f20980: fix mistakes on last commit (sarahayu) [#635](https://github.com/UC-Davis-molecular-computing/scadnano/pull/635)
- 5dc42c3: fix typo on ascii art (sarahayu) [#635](https://github.com/UC-Davis-molecular-computing/scadnano/pull/635)
- f8f184c: bumped version (David Doty) [#682](https://github.com/UC-Davis-molecular-computing/scadnano/pull/682)
- e3eb58d: cleaned up menu (David Doty) [#682](https://github.com/UC-Davis-molecular-computing/scadnano/pull/682)
- b708514: closes [#608](https://github.com/UC-Davis-molecular-computing/scadnano/issues/608) (Cesar Alonso Guzman Avina) [#635](https://github.com/UC-Davis-molecular-computing/scadnano/pull/635)
- e9c4d5e: Fixing ASCII art to match python format (rishabhmudradi) [#635](https://github.com/UC-Davis-molecular-computing/scadnano/pull/635)
- 8ea5202: added requested changes (Cesar Alonso Guzman Avina) [#631](https://github.com/UC-Davis-molecular-computing/scadnano/pull/631)
- de5fa9f: fixed bug, and revised context menu item (Cesar Alonso Guzman Avina) [#636](https://github.com/UC-Davis-molecular-computing/scadnano/pull/636)
- dd63e08: added unit tests for deleting helices (Cesar Alonso Guzman Avina) [#636](https://github.com/UC-Davis-molecular-computing/scadnano/pull/636)
- e69dc4a: edit idt fields on a single strand (rishabhmudradi) [#643](https://github.com/UC-Davis-molecular-computing/scadnano/pull/643)
- 16294ec: fix shift-clicking not working at times (sarahayu) [#644](https://github.com/UC-Davis-molecular-computing/scadnano/pull/644)
- 0c14d40: closes [#420](https://github.com/UC-Davis-molecular-computing/scadnano/issues/420) (sarahayu) [#641](https://github.com/UC-Davis-molecular-computing/scadnano/pull/641)
- 5b638d1: disable hotkeys when adjusting or adding helix groups (sarahayu) [#641](https://github.com/UC-Davis-molecular-computing/scadnano/pull/641)
- c85b7dc: Revert "[#628](https://github.com/UC-Davis-molecular-computing/scadnano/issues/628) deleting helices when using multiple groups of helixes causes the saved .sc file to be an illegal design when opened" (Cesar Alonso Guzman Avina) [#637](https://github.com/UC-Davis-molecular-computing/scadnano/pull/637)
- 9749337: closes [#628](https://github.com/UC-Davis-molecular-computing/scadnano/issues/628) (Cesar Alonso Guzman Avina) [#639](https://github.com/UC-Davis-molecular-computing/scadnano/pull/639)
- 2d8bab5: closes [#628](https://github.com/UC-Davis-molecular-computing/scadnano/issues/628): deleting helices when using multiple groups of helices (Cesar Alonso Guzman Avina) [#639](https://github.com/UC-Davis-molecular-computing/scadnano/pull/639)
- 97ea21b: closes [#561](https://github.com/UC-Davis-molecular-computing/scadnano/issues/561): add ability to edit IDT fields of a strand (rishabhmudradi) [#643](https://github.com/UC-Davis-molecular-computing/scadnano/pull/643)
- 458b407: Revert "disable hotkeys when adjusting or adding helix groups" (sarahayu) [#641](https://github.com/UC-Davis-molecular-computing/scadnano/pull/641)
- e75b8a2: fixes [#640](https://github.com/UC-Davis-molecular-computing/scadnano/issues/640) (sarahayu) [#642](https://github.com/UC-Davis-molecular-computing/scadnano/pull/642)
- 2af9487: added print warning if side helices are not in view; a good proxy for "the design didn't load but the view is trying to draw itself" (David Doty) [#682](https://github.com/UC-Davis-molecular-computing/scadnano/pull/682)
- 4b80176: fixed bug where it was assumed Modificaiton.idt_text is non-null, but it is nullable. Also marked it nullable in each concrete subclass. (David Doty) [#682](https://github.com/UC-Davis-molecular-computing/scadnano/pull/682)
- 696208c: Merge branch 'dev' into [#628](https://github.com/UC-Davis-molecular-computing/scadnano/issues/628)-Deleting-Helices-when-using-multiple-groups-of-helixes-causes-the-saved-.sc-file-to-be-an-Illegal-Design-when-opened (Cesar Alonso Guzman Avina) [#639](https://github.com/UC-Davis-molecular-computing/scadnano/pull/639)
- 1175094: Readded previous commits that were removed (Cesar Alonso Guzman Avina) [#639](https://github.com/UC-Davis-molecular-computing/scadnano/pull/639)
- 482a0d0: Update modification.dart (David Doty) [#682](https://github.com/UC-Davis-molecular-computing/scadnano/pull/682)
- 1cc202e: Adding 4 submenue items to edit IDT fields (rishabhmudradi) [#643](https://github.com/UC-Davis-molecular-computing/scadnano/pull/643)
- 72f9411: removing the original edit_idt_fields feature (rishabhmudradi) [#643](https://github.com/UC-Davis-molecular-computing/scadnano/pull/643)
- ca01aa7: updating code for default fields (rishabhmudradi) [#643](https://github.com/UC-Davis-molecular-computing/scadnano/pull/643)
- 7864065: fixing bug to add plate/well (rishabhmudradi) [#643](https://github.com/UC-Davis-molecular-computing/scadnano/pull/643)
- 60c7ddf: Merge branch 'dev' into [#561](https://github.com/UC-Davis-molecular-computing/scadnano/issues/561)-add-ability-to-edit-IDT-fields-of-a-strand- (Rishabh Mudradi) [#643](https://github.com/UC-Davis-molecular-computing/scadnano/pull/643)
- 0bdee9b: add svg elements and hook components (sarahayu) [#646](https://github.com/UC-Davis-molecular-computing/scadnano/pull/646)
- d30aace: Added x,y,z axis arrows for side and main view (Cesar Alonso Guzman Avina) [#646](https://github.com/UC-Davis-molecular-computing/scadnano/pull/646)
- 57e4078: fix tooltip and change svg pointer events (sarahayu) [#646](https://github.com/UC-Davis-molecular-computing/scadnano/pull/646)
- 05b2256: fixes [#163](https://github.com/UC-Davis-molecular-computing/scadnano/issues/163) (sarahayu) [#644](https://github.com/UC-Davis-molecular-computing/scadnano/pull/644)
- 26eb09e: added css for side eye and main view eye (Cesar Alonso Guzman Avina) [#646](https://github.com/UC-Davis-molecular-computing/scadnano/pull/646)
- e48f268: updatedt README to state that Edge is supported now that issue [#127](https://github.com/UC-Davis-molecular-computing/scadnano/issues/127) seems to be solved (David Doty) [#682](https://github.com/UC-Davis-molecular-computing/scadnano/pull/682)
- 74448a5: adding disable option for submenu (rishabhmudradi) [#643](https://github.com/UC-Davis-molecular-computing/scadnano/pull/643)
- a1057fc: remove eye feature and change drawing order of axes (sarahayu) [#646](https://github.com/UC-Davis-molecular-computing/scadnano/pull/646)
- 0b6d706: move arrows closer to corner (sarahayu) [#646](https://github.com/UC-Davis-molecular-computing/scadnano/pull/646)
- 97bec94: added Show/Hide Axis Arrows as a View option (Cesar Alonso Guzman Avina) [#646](https://github.com/UC-Davis-molecular-computing/scadnano/pull/646)
- 7f2e872: closes [#403](https://github.com/UC-Davis-molecular-computing/scadnano/issues/403) : add axis arrows to main view and side view (Cesar Alonso Guzman Avina) [#646](https://github.com/UC-Davis-molecular-computing/scadnano/pull/646)
- b46505f: Merge branch 'dev' into [#403](https://github.com/UC-Davis-molecular-computing/scadnano/issues/403)-add-axis-arrows-to-main-view-and-side-view (Cesar Alonso Guzman Avina) [#646](https://github.com/UC-Davis-molecular-computing/scadnano/pull/646)
- 2490794: added toggle edit mode feature (Cesar Alonso Guzman Avina) [#651](https://github.com/UC-Davis-molecular-computing/scadnano/pull/651)
- 9b241ed: add image file getters (sarahayu) [#651](https://github.com/UC-Davis-molecular-computing/scadnano/pull/651)
- 11a7b47: added images to buttons in edit mode menu (Cesar Alonso Guzman Avina) [#651](https://github.com/UC-Davis-molecular-computing/scadnano/pull/651)
- e3a30b8: add cleanup css and all_ends image link feature (sarahayu) [#651](https://github.com/UC-Davis-molecular-computing/scadnano/pull/651)
- e0c001b: added select mode images (Cesar Alonso Guzman Avina) [#651](https://github.com/UC-Davis-molecular-computing/scadnano/pull/651)
- b9f4710: rename axis arrow action (sarahayu) [#646](https://github.com/UC-Davis-molecular-computing/scadnano/pull/646)
- fa03809: fixes [#645](https://github.com/UC-Davis-molecular-computing/scadnano/issues/645): crash on edit modification (rishabhmudradi) [#649](https://github.com/UC-Davis-molecular-computing/scadnano/pull/649)
- 175c473: add axis labels (sarahayu) [#646](https://github.com/UC-Davis-molecular-computing/scadnano/pull/646)
- 7493548: adding new images (rishabhmudradi) [#651](https://github.com/UC-Davis-molecular-computing/scadnano/pull/651)
- 4560662: closes [#224](https://github.com/UC-Davis-molecular-computing/scadnano/issues/224): allow edit mode/selection mode to be hidable, and replace words with small icons (rishabhmudradi) [#651](https://github.com/UC-Davis-molecular-computing/scadnano/pull/651)
- 58ffee0: closes [#437](https://github.com/UC-Davis-molecular-computing/scadnano/issues/437): add tooltips to edit and select mode buttons (rishabhmudradi) [#651](https://github.com/UC-Davis-molecular-computing/scadnano/pull/651)
- 9f144a4: Merge branch 'dev' into [#224](https://github.com/UC-Davis-molecular-computing/scadnano/issues/224)-allow-edit-mode/selection-mode-to-be-hidable-and-replace-words-with-small-icons (Rishabh Mudradi) [#651](https://github.com/UC-Davis-molecular-computing/scadnano/pull/651)
- 265719c: added citation request to landing page (David Doty) [#682](https://github.com/UC-Davis-molecular-computing/scadnano/pull/682)
- cfb5405: added citation request to landing page (David Doty) [#682](https://github.com/UC-Davis-molecular-computing/scadnano/pull/682)
- e54b139: fixed bibtex link (David Doty) [#682](https://github.com/UC-Davis-molecular-computing/scadnano/pull/682)
- b6b1efc: Update error_message.dart (David Doty) [#682](https://github.com/UC-Davis-molecular-computing/scadnano/pull/682)
- 2b8fec8: final icon modfications (rishabhmudradi) [#651](https://github.com/UC-Davis-molecular-computing/scadnano/pull/651)
- 38ca294: improved edit mode toggle button (rishabhmudradi) [#651](https://github.com/UC-Davis-molecular-computing/scadnano/pull/651)
- d1c7de8: closes [#654](https://github.com/UC-Davis-molecular-computing/scadnano/issues/654): domain name moves from 3' to 5' end when moving strand (rishabhmudradi) [#656](https://github.com/UC-Davis-molecular-computing/scadnano/pull/656)
- f3dcc69: Update define_root_dir.sh (David Doty) [#682](https://github.com/UC-Davis-molecular-computing/scadnano/pull/682)
- f82ddc7: Fixes [#655](https://github.com/UC-Davis-molecular-computing/scadnano/issues/655); side menu not working in scadnano.org/dev (Benjamin Lee) [#658](https://github.com/UC-Davis-molecular-computing/scadnano/pull/658)
- f628ee4: fixing bug (rishabhmudradi) [#649](https://github.com/UC-Davis-molecular-computing/scadnano/pull/649)
- 293bde9: switched enum type to BuiltValue (rishabhmudradi) [#649](https://github.com/UC-Davis-molecular-computing/scadnano/pull/649)
- 0983edc: fixes [#664](https://github.com/UC-Davis-molecular-computing/scadnano/issues/664): allow oxDNA export when multiple helix groups are present (David Doty) [#666](https://github.com/UC-Davis-molecular-computing/scadnano/pull/666)
- abe9913: closes [#665](https://github.com/UC-Davis-molecular-computing/scadnano/issues/665): export oxDNA for only selected strands (David Doty) [#669](https://github.com/UC-Davis-molecular-computing/scadnano/pull/669)
- 2dfb06e: Update oxdna_export.dart (David Doty) [#669](https://github.com/UC-Davis-molecular-computing/scadnano/pull/669)
- eed9d94: added more explicit description of yaw, pitch, roll angles and linked to API documentation for details (David Doty) [#682](https://github.com/UC-Davis-molecular-computing/scadnano/pull/682)
- e9bcc7a: added check for helices_view_order_inverse being well-defined (currently throws an exception, but more informative than the error it was causing previously) (David Doty) [#682](https://github.com/UC-Davis-molecular-computing/scadnano/pull/682)
- d49cc9e: changed error message on trying to move DNA ends in different helix groups (previously said strands instead of DNA ends) (David Doty) [#682](https://github.com/UC-Davis-molecular-computing/scadnano/pull/682)
- 452576a: creating modification_type (rishabhmudradi) [#649](https://github.com/UC-Davis-molecular-computing/scadnano/pull/649)
- 3894fab: added roll_of_helix method to Design (to add group's roll to Helix.roll) (David Doty) [#676](https://github.com/UC-Davis-molecular-computing/scadnano/pull/676)
- 1d88414: Merge branch 'dev' into crash-on-edit-modification-[#645](https://github.com/UC-Davis-molecular-computing/scadnano/issues/645) (David Doty) [#649](https://github.com/UC-Davis-molecular-computing/scadnano/pull/649)
- 3e26e1f: added comments and changed mirrored_domain name (Cesar Alonso Guzman Avina) [#656](https://github.com/UC-Davis-molecular-computing/scadnano/pull/656)
- 3936d7b: closes [#671](https://github.com/UC-Davis-molecular-computing/scadnano/issues/671) (Cesar Alonso Guzman Avina) [#672](https://github.com/UC-Davis-molecular-computing/scadnano/pull/672)
- 91bed90: closes [#670](https://github.com/UC-Davis-molecular-computing/scadnano/issues/670) (Cesar Alonso Guzman Avina) [#672](https://github.com/UC-Davis-molecular-computing/scadnano/pull/672)
- 8db70fb: some memoized getters in Strand were returning mutable lists; changed to BuiltList for safety (David Doty) [#656](https://github.com/UC-Davis-molecular-computing/scadnano/pull/656)
- e3a1bd7: modified comments in move_strand function in strands_reducer (David Doty) [#656](https://github.com/UC-Davis-molecular-computing/scadnano/pull/656)
- 0ccdc48: added assert statement about helices_view_order to help identify bug in [#668](https://github.com/UC-Davis-molecular-computing/scadnano/issues/668) (David Doty) [#656](https://github.com/UC-Davis-molecular-computing/scadnano/pull/656)
- 1b43ce6: Merge branch 'dev' into [#654](https://github.com/UC-Davis-molecular-computing/scadnano/issues/654)-domain-name-moves-from-3'-to-5'-end-when-moving-strand (David Doty) [#656](https://github.com/UC-Davis-molecular-computing/scadnano/pull/656)
- eb8ab25: fixes [#670](https://github.com/UC-Davis-molecular-computing/scadnano/issues/670): edit mode menu hidden on zoom in (sarahayu) [#672](https://github.com/UC-Davis-molecular-computing/scadnano/pull/672)
- 2f98ac0: fixes [#671](https://github.com/UC-Davis-molecular-computing/scadnano/issues/671): fix crash when loading for first time (sarahayu) [#672](https://github.com/UC-Davis-molecular-computing/scadnano/pull/672)
- 32fac9a: undid the effect of [#654](https://github.com/UC-Davis-molecular-computing/scadnano/issues/654), so that domain names now stay associated to the original domain when strands move to reverse orientation (David Doty) [#656](https://github.com/UC-Davis-molecular-computing/scadnano/pull/656)
- 696ce81: changed type from Iterable<String> to BuiltList<String> (Cesar Alonso Guzman Avina) [#675](https://github.com/UC-Davis-molecular-computing/scadnano/pull/675)
- 47c54fd: fixes [#674](https://github.com/UC-Davis-molecular-computing/scadnano/issues/674): remove warning that appears in console on local host when adding modification (sarahayu) [#675](https://github.com/UC-Davis-molecular-computing/scadnano/pull/675)
- 1391a5f: add comment with link referencing fix (sarahayu) [#675](https://github.com/UC-Davis-molecular-computing/scadnano/pull/675)
- b34de1a: fixes [#667](https://github.com/UC-Davis-molecular-computing/scadnano/issues/667): make scadnano pitch angle agree with oxDNA (David Doty) [#676](https://github.com/UC-Davis-molecular-computing/scadnano/pull/676)
- 9ee4768: bumped version to 0.17.0 (breaking change in oxDNA export since rotation definitions were changed) (David Doty) [#682](https://github.com/UC-Davis-molecular-computing/scadnano/pull/682)
- 3b35ac8: closes [#679](https://github.com/UC-Davis-molecular-computing/scadnano/issues/679): move selected helices to group (David Doty) [#687](https://github.com/UC-Davis-molecular-computing/scadnano/pull/687)
- 3669de3: added unit tests and fixed bug with one group (rishabhmudradi) [#687](https://github.com/UC-Davis-molecular-computing/scadnano/pull/687)
- 34bd3c0: added more descriptive error messages (rishabhmudradi) [#680](https://github.com/UC-Davis-molecular-computing/scadnano/pull/680)
- d2aaf2b: fixes [#678](https://github.com/UC-Davis-molecular-computing/scadnano/issues/678): make more useful error message when helices view order input is invalid (sarahayu) [#680](https://github.com/UC-Davis-molecular-computing/scadnano/pull/680)
- 4b58946: added more comments detailing how to handle moving helices from one group to another (David Doty) [#687](https://github.com/UC-Davis-molecular-computing/scadnano/pull/687)
- 240c1ad: Implement cadnano import export in dart ([#653](https://github.com/UC-Davis-molecular-computing/scadnano/issues/653)) (Benjamin Lee) [#653](https://github.com/UC-Davis-molecular-computing/scadnano/pull/653)
- d884e37: update test cases for new domain name move behaviour (sarahayu) [#656](https://github.com/UC-Davis-molecular-computing/scadnano/pull/656)
- 69b4d4f: fixes [#684](https://github.com/UC-Davis-molecular-computing/scadnano/issues/684) (sarahayu) [#688](https://github.com/UC-Davis-molecular-computing/scadnano/pull/688)
- dbb2f4b: Fixes [#677](https://github.com/UC-Davis-molecular-computing/scadnano/issues/677); adjusting helices view order should update view ([#685](https://github.com/UC-Davis-molecular-computing/scadnano/issues/685)) (Benjamin Lee) [#685](https://github.com/UC-Davis-molecular-computing/scadnano/pull/685)
- 765e9b3: add requested changes (sarahayu) [#688](https://github.com/UC-Davis-molecular-computing/scadnano/pull/688)
- c0af5e3: Add doc comments for reassign_svg_positions and helices_assign_svg (Benjamin Lee) [#689](https://github.com/UC-Davis-molecular-computing/scadnano/pull/689)
- fb21b62: Update README.md (David Doty) [#682](https://github.com/UC-Davis-molecular-computing/scadnano/pull/682)
- da0ff7e: closes [#690](https://github.com/UC-Davis-molecular-computing/scadnano/issues/690): highlight helices in main view if selected (sarahayu) [#695](https://github.com/UC-Davis-molecular-computing/scadnano/pull/695)
- 71926dc: closes [#691](https://github.com/UC-Davis-molecular-computing/scadnano/issues/691): allow helices to be selected from main view (sarahayu) [#695](https://github.com/UC-Davis-molecular-computing/scadnano/pull/695)
- 2960cc3: remove commented out lines (sarahayu) [#695](https://github.com/UC-Davis-molecular-computing/scadnano/pull/695)
- dc1280a: gray out 'set group' instead of disabling if no other groups are available (sarahayu) [#695](https://github.com/UC-Davis-molecular-computing/scadnano/pull/695)
- 5ad5d74: possible fix for move group assertion fail (sarahayu) [#698](https://github.com/UC-Davis-molecular-computing/scadnano/pull/698)
- 4060489: fixes [#696](https://github.com/UC-Davis-molecular-computing/scadnano/issues/696): Fix Assertion Failed Error When Attempting to Move Group (sarahayu) [#698](https://github.com/UC-Davis-molecular-computing/scadnano/pull/698)
- 25b9657: Fixes [#699](https://github.com/UC-Davis-molecular-computing/scadnano/issues/699); Fix release note workflow  (Benjamin Lee) [#700](https://github.com/UC-Davis-molecular-computing/scadnano/pull/700)

[Changes][v0.17.0]


<a id="v0.16.3"></a>
## [v0.16.3](https://github.com/UC-Davis-molecular-computing/scadnano/releases/tag/v0.16.3) - 2021-08-03

## fixed bug in oxDNA export

We fixed a bug ([#633](https://github.com/UC-Davis-molecular-computing/scadnano/issues/633)) in oxDNA export that made the helix roll go the opposite rotational direction from where it should have been.

## submenus to reduce clutter

We've introduced submenus for the top-level menu and right-click context menus to reduce the amount of clutter and make it easier to fit the whole menu on the screen:

![image](https://user-images.githubusercontent.com/19274365/128057817-42405d7a-6373-4977-bf8d-a6277636bb9b.png)

## Microsoft Edge supported
The issues we previously saw with Microsoft Edge (e.g., [#127](https://github.com/UC-Davis-molecular-computing/scadnano/issues/127) and some strangeness with mouse wheel/two-finger zoom) seem to be gone. We aren't sure why they are gone, but at any rate, scadnano now seems to work well with the [Edge](https://www.microsoft.com/en-us/edge) browser, so we're declaring it officially supported.

## Commits
- [[e6c4e4c](https://github.com/UC-Davis-molecular-computing/scadnano/commit/e6c4e4c44211e1313b4ea4220db1d7db0c3e3b9a)]: add nested contextmenu and move main contextmenu when it doesn't fit (sarahayu) [#624](https://github.com/UC-Davis-molecular-computing/scadnano/pull/624)
- [[43eeba4](https://github.com/UC-Davis-molecular-computing/scadnano/commit/43eeba45337f8eb2509ee07c3a3dc73c08ce9c5b)]: align submenu based on if they fit within viewport (sarahayu) [#624](https://github.com/UC-Davis-molecular-computing/scadnano/pull/624)
- [[aea6842](https://github.com/UC-Davis-molecular-computing/scadnano/commit/aea6842dac3d3e4688c19e869de63ab16bd89a9b)]: fix bug where submenus don't align correctly when directly clicking from one strand to another (sarahayu) [#624](https://github.com/UC-Davis-molecular-computing/scadnano/pull/624)
- [[072a569](https://github.com/UC-Davis-molecular-computing/scadnano/commit/072a5691c7c261bcd6e98aec60e6a4251827dc8d)]: translate menu based on bottom/right edge of context menu (sarahayu) [#624](https://github.com/UC-Davis-molecular-computing/scadnano/pull/624)
- [[abe9c89](https://github.com/UC-Davis-molecular-computing/scadnano/commit/abe9c89dff59c15e670b84f00d9f8b9268b97001)]: Added dropdown menus for Navbar (Cesar Alonso Guzman Avina) [#624](https://github.com/UC-Davis-molecular-computing/scadnano/pull/624)
- [[d287bda](https://github.com/UC-Davis-molecular-computing/scadnano/commit/d287bdaeed0dfc22dcb0e8d2b1e31d1c449b9c64)]: replace NavDropdown with MenuDropdownRight (sarahayu) [#624](https://github.com/UC-Davis-molecular-computing/scadnano/pull/624)
- [[2866d62](https://github.com/UC-Davis-molecular-computing/scadnano/commit/2866d62cc42dfbc89ed7c23883297f698fab6cbb)]: move assign domain name to edit names submenu (sarahayu) [#624](https://github.com/UC-Davis-molecular-computing/scadnano/pull/624)
- [[62da977](https://github.com/UC-Davis-molecular-computing/scadnano/commit/62da977c2d76070f58c65725fb20134b9df00f87)]: closes [#557](https://github.com/UC-Davis-molecular-computing/scadnano/issues/557) [#618](https://github.com/UC-Davis-molecular-computing/scadnano/issues/618) enable submenus in context menus and top level menu and move context menu position when it doesn't fit into window (sarahayu) [#624](https://github.com/UC-Davis-molecular-computing/scadnano/pull/624)
- [[f62cf4e](https://github.com/UC-Davis-molecular-computing/scadnano/commit/f62cf4e58bfda1aae3a7a7979c987e2fce56d46c)]: Merge branch 'dev' into [#557](https://github.com/UC-Davis-molecular-computing/scadnano/issues/557)-[#618](https://github.com/UC-Davis-molecular-computing/scadnano/issues/618)-enable-submenus-in-context-menus-and-top-level-menu-and-move-context-menu-position-when-it-doesn't-fit-into-window (sarahayu) [#624](https://github.com/UC-Davis-molecular-computing/scadnano/pull/624)
- [[68be43b](https://github.com/UC-Davis-molecular-computing/scadnano/commit/68be43be1a7a141168f4949243874c9cadd11931)]: fix react key error for view_menu (sarahayu) [#624](https://github.com/UC-Davis-molecular-computing/scadnano/pull/624)
- [[c5ebed3](https://github.com/UC-Davis-molecular-computing/scadnano/commit/c5ebed309cf164656be8ec3c5f70ca5350579ab6)]: bumped version (David Doty) [#634](https://github.com/UC-Davis-molecular-computing/scadnano/pull/634)
- [[ad1cb2b](https://github.com/UC-Davis-molecular-computing/scadnano/commit/ad1cb2bbaeb15edb883299d54f037b7de983aa8a)]: add comments explaining how contextmenu positioning works (sarahayu) [#624](https://github.com/UC-Davis-molecular-computing/scadnano/pull/624)
- [[4338377](https://github.com/UC-Davis-molecular-computing/scadnano/commit/4338377dc0ba3a567bea626cc863f2a0002977af)]: closes [#629](https://github.com/UC-Davis-molecular-computing/scadnano/issues/629): add "bug report/feature request" link to Help menu, linking to scadnano GitHub issues page (David Doty) [#632](https://github.com/UC-Davis-molecular-computing/scadnano/pull/632)
- [[83df613](https://github.com/UC-Davis-molecular-computing/scadnano/commit/83df613ba343d4219066008f050f1ac2ef990cc9)]: formatting (David Doty) [#634](https://github.com/UC-Davis-molecular-computing/scadnano/pull/634)
- [[4dbd62d](https://github.com/UC-Davis-molecular-computing/scadnano/commit/4dbd62d511c45a18110e1eeff66dac5da9afc267)]: fixes [#633](https://github.com/UC-Davis-molecular-computing/scadnano/issues/633): fix Helix.roll translation to nucleotide positions in oxDNA export (David Doty) [#634](https://github.com/UC-Davis-molecular-computing/scadnano/pull/634)

[Changes][v0.16.3]


<a id="v0.16.2"></a>
## [v0.16.2](https://github.com/UC-Davis-molecular-computing/scadnano/releases/tag/v0.16.2) - 2021-07-31

Fixes bugs in oxDNA export that would cause exported files not to be simulatable on oxDNA (due to non-cubic bounding box) and that, even with a cubic bounding box, would cause stable structures to melt.

Also fixes some other bugs described below related to [#608](https://github.com/UC-Davis-molecular-computing/scadnano/issues/608) and [#474](https://github.com/UC-Davis-molecular-computing/scadnano/issues/474).

## Commits
- [[3b37848](https://github.com/UC-Davis-molecular-computing/scadnano/commit/3b378485fe6757d2cf1f0b2728d736e83873ff07)]: Added memoized getters from address, app_state, domain, select_mode, and select_mode_state files (Cesar Alonso Guzman Avina) [#627](https://github.com/UC-Davis-molecular-computing/scadnano/pull/627)
- [[e9443d2](https://github.com/UC-Davis-molecular-computing/scadnano/commit/e9443d2a9df78ae943cf26ec8eb4a9ad23079f8b)]: replace all references of domains function to new getter (sarahayu) [#627](https://github.com/UC-Davis-molecular-computing/scadnano/pull/627)
- [[fa8b427](https://github.com/UC-Davis-molecular-computing/scadnano/commit/fa8b4277e9347385baa1340f6e16943263b1758e)]: Finished making memoized getters in strand.dart (Cesar Alonso Guzman Avina) [#627](https://github.com/UC-Davis-molecular-computing/scadnano/pull/627)
- [[7249bbc](https://github.com/UC-Davis-molecular-computing/scadnano/commit/7249bbc58101268dec1e6def2f04634cc15d42cd)]: rename domain name complement reducer and change Strand domains method to memoized getter (sarahayu) [#627](https://github.com/UC-Davis-molecular-computing/scadnano/pull/627)
- [[64656be](https://github.com/UC-Davis-molecular-computing/scadnano/commit/64656be95e514dc33522ed856200183fb8133a1e)]: Update oxdna_export.dart (Cesar Alonso Guzman Avina) [#627](https://github.com/UC-Davis-molecular-computing/scadnano/pull/627)
- [[b590c50](https://github.com/UC-Davis-molecular-computing/scadnano/commit/b590c502283e4eea13216800787aca1d7f541505)]: convert functions to memoized getters for grid and helix (sarahayu) [#627](https://github.com/UC-Davis-molecular-computing/scadnano/pull/627)
- [[de9381d](https://github.com/UC-Davis-molecular-computing/scadnano/commit/de9381d5b080b6d0eda375f2508b7b7161eb67df)]: removed word "export" from options under Export menu (David Doty) [#630](https://github.com/UC-Davis-molecular-computing/scadnano/pull/630)
- [[e668743](https://github.com/UC-Davis-molecular-computing/scadnano/commit/e6687433f38ea20b3ad286ea684cc2f343529bcc)]: closes [#608](https://github.com/UC-Davis-molecular-computing/scadnano/issues/608): Fix crash bug on assigning DNA sequence (Cesar Alonso Guzman Avina) [#623](https://github.com/UC-Davis-molecular-computing/scadnano/pull/623)
- [[452b79c](https://github.com/UC-Davis-molecular-computing/scadnano/commit/452b79c9715ec278cdc975e5369d8d7962fba253)]: completed tutorial's incomplete sentence indiciating how to use autopaste and join selected ends by crossovers (David Doty) [#630](https://github.com/UC-Davis-molecular-computing/scadnano/pull/630)
- [[84b9f9f](https://github.com/UC-Davis-molecular-computing/scadnano/commit/84b9f9f29eddbeec7938d4ae86dcc0956a92c9cb)]: closes [#474](https://github.com/UC-Davis-molecular-computing/scadnano/issues/474): prevent deletions and insertions from duplication when moving/copying strands (rishabhmudradi) [#625](https://github.com/UC-Davis-molecular-computing/scadnano/pull/625)
- [[01113f2](https://github.com/UC-Davis-molecular-computing/scadnano/commit/01113f2c835efa7a650fee13956b6a68f5689d44)]: closes [#612](https://github.com/UC-Davis-molecular-computing/scadnano/issues/612) make memoized getters for zero argument methods in State BuiltValue classes (Cesar Alonso Guzman Avina) [#627](https://github.com/UC-Davis-molecular-computing/scadnano/pull/627)
- [[46c729f](https://github.com/UC-Davis-molecular-computing/scadnano/commit/46c729f72ceb7eced765700ad6f1bd64460a195e)]: Merge branch 'dev' into [#612](https://github.com/UC-Davis-molecular-computing/scadnano/issues/612)-make-memoized-getters-for-zero-argument-methods-in-State-BuiltValue-classes (Cesar Alonso Guzman Avina) [#627](https://github.com/UC-Davis-molecular-computing/scadnano/pull/627)
- [[bc29028](https://github.com/UC-Davis-molecular-computing/scadnano/commit/bc2902880647865b2edaf63610da4de37a72b2a6)]: adjusted domains_selectable to getter (Cesar Alonso Guzman Avina) [#627](https://github.com/UC-Davis-molecular-computing/scadnano/pull/627)
- [[45035c5](https://github.com/UC-Davis-molecular-computing/scadnano/commit/45035c55a0a066bfb9748c6580e396e74fe7ad89)]: fixed non-unique ID error with DialogRadio components (David Doty) [#630](https://github.com/UC-Davis-molecular-computing/scadnano/pull/630)
- [[3d038d6](https://github.com/UC-Davis-molecular-computing/scadnano/commit/3d038d66e01c4fb91fae7e5b0ca3d66bcbb2709a)]: Delete xlsx.full.min.js (David Doty) [#630](https://github.com/UC-Davis-molecular-computing/scadnano/pull/630)
- [[6db5569](https://github.com/UC-Davis-molecular-computing/scadnano/commit/6db5569a1f074b66b6819ad9eb715fed41816028)]: corrected bad forward vector in oxDNA export that caused DNA origami to melt upon relaxation in oxDNA (David Doty) [#630](https://github.com/UC-Davis-molecular-computing/scadnano/pull/630)
- [[74ef8bf](https://github.com/UC-Davis-molecular-computing/scadnano/commit/74ef8bf751f2348b63c54765ebad30608ef69772)]: updated oxDNA export to use cubic bounding box (taking all three sides to be max of computed bounding box) (David Doty) [#630](https://github.com/UC-Davis-molecular-computing/scadnano/pull/630)
- [[85bac1a](https://github.com/UC-Davis-molecular-computing/scadnano/commit/85bac1ac8170c929afa53ec31324d687dca62938)]: bumped version (David Doty) [#630](https://github.com/UC-Davis-molecular-computing/scadnano/pull/630)

[Changes][v0.16.2]


<a id="v0.16.1"></a>
## [v0.16.1](https://github.com/UC-Davis-molecular-computing/scadnano/releases/tag/v0.16.1) - 2021-07-18

New features:

## export to oxDNA
See [#589](https://github.com/UC-Davis-molecular-computing/scadnano/issues/589). Exporting to the tool [oxDNA](https://oxdna.org/) and the web app [oxView](https://sulcgroup.github.io/oxdna-viewer/) is now supported via the Export menu:

![image](https://user-images.githubusercontent.com/19274365/126076905-e432bcfc-4470-4e88-8825-f2fadcd7084e.png)

[oxView](https://sulcgroup.github.io/oxdna-viewer/) can be used to visualize the intended 3D structure of the design, with base positions inferred based on Helix (x,y,z) position and roll angle, and HelixGroup (pitch, yaw, roll) orientation angles. [oxDNA](https://oxdna.org/) can be used to simulate physical stress and motion to predict an expected 3D structure.

Other export options, such as exporting to cadnano, have been moved from the File menu to the Export menu. (Importing from cadnano is still under the File menu.)

This is also supported in scripts via the [scadnano Python package](https://github.com/UC-Davis-molecular-computing/scadnano-python-package/issues/139); see https://github.com/UC-Davis-molecular-computing/scadnano-python-package/releases/tag/v0.16.1

## add "assign domain complement from bound strands" 
See [#592](https://github.com/UC-Davis-molecular-computing/scadnano/issues/592). You can right click on a strand/domain (or group of selected strands/domains) and assign their domain names to the "complement" name (adding/removing a `*` at the end of the name) of whatever domain(s) they are bound to. For example, if a strand is selected with domains `d1` and `d2`, which are bound to domains with names `ABC` and `XYZ*`, then afterward, domain `d1` will have name `ABC*` and domain `d2` will have name `XYZ`.

Domains are considered "bound" if they are on the same helix, in opposite directions, with the same `start` and `end` offsets.

For example, select a few strands bound to strands with domain names and right-click to select "assign domain name complement from bound strands":

![image](https://user-images.githubusercontent.com/19274365/126076958-105ebea6-dabe-43da-b5e2-069c6301cb37.png)

Then new domain names are assigned:

![image](https://user-images.githubusercontent.com/19274365/126076963-55243c5b-7dd2-48f7-be7f-a16d74069006.png)


## zoom speed controllable
See [#587](https://github.com/UC-Davis-molecular-computing/scadnano/issues/587). The Zoom speed is now controllable from the View menu. This helps with mice/trackpads that have different sensitivities.

## add option to export DNA sequences for only selected strands
See [#537](https://github.com/UC-Davis-molecular-computing/scadnano/issues/537). You can select a subset of strands and export DNA sequences for only those selected.



## Commits
- [[518e1f3](https://github.com/UC-Davis-molecular-computing/scadnano/commit/518e1f396c7427b5e905b60cc956a1e66f836c21)]: CSS styles now show open hand cursor on SVG background, unless Shift or Ctrl is pressed to enable select box dragging, in which case cursor is crosshair; for some reason introduced a bug in Firefox where it crashes if the selection box is dragged too quickly (David Doty) [#620](https://github.com/UC-Davis-molecular-computing/scadnano/pull/620)
- [[6894c73](https://github.com/UC-Davis-molecular-computing/scadnano/commit/6894c731df3ece3ec82cabfccdb9ce277621495f)]: Merge branch 'dev' into show-hand-grabbing-cursor-when-pointer-is-able-to-grab-for-click-and-drag-panning (David Doty) [#620](https://github.com/UC-Davis-molecular-computing/scadnano/pull/620)
- [[6146cd0](https://github.com/UC-Davis-molecular-computing/scadnano/commit/6146cd0a263edc8afd67ac11b8fb73835392d6cc)]: closes [#603](https://github.com/UC-Davis-molecular-computing/scadnano/issues/603); add link to M13 variants in assign DNA sequence dialog; also gives displayed names of sequences more intuitive values (David Doty) [#605](https://github.com/UC-Davis-molecular-computing/scadnano/pull/605)
- [[30f30c2](https://github.com/UC-Davis-molecular-computing/scadnano/commit/30f30c298f1243caafce40ac75f1adba6245b77c)]: started implementing export of only selected strands; committing to we can merge changes from recent PR to dev (David Doty) [#606](https://github.com/UC-Davis-molecular-computing/scadnano/pull/606)
- [[98121fc](https://github.com/UC-Davis-molecular-computing/scadnano/commit/98121fcdc4f8b3d316d15ff8b2dd7af00ffed0bd)]: Merge branch 'dev' into issue-537-add-option-to-export-DNA-sequences-for-only-selected-strands (David Doty) [#606](https://github.com/UC-Davis-molecular-computing/scadnano/pull/606)
- [[7ed5c4e](https://github.com/UC-Davis-molecular-computing/scadnano/commit/7ed5c4e6b1791764f53ba350dc92ca1f611e82c4)]: fixes [#537](https://github.com/UC-Davis-molecular-computing/scadnano/issues/537); add option to export DNA sequences for only selected strands (David Doty) [#606](https://github.com/UC-Davis-molecular-computing/scadnano/pull/606)
- [[4c7c7e5](https://github.com/UC-Davis-molecular-computing/scadnano/commit/4c7c7e5b689a136067160e9d6442f1d8fb997131)]: Closes [#592](https://github.com/UC-Davis-molecular-computing/scadnano/issues/592): add "assign domain complement from bound strands" option (Cesar Alonso Guzman Avina) [#615](https://github.com/UC-Davis-molecular-computing/scadnano/pull/615)
- [[ebb01ea](https://github.com/UC-Davis-molecular-computing/scadnano/commit/ebb01ea00dab80625fd5a62782e9bb27e1773cb7)]: Fixed bug in with_domain_name and with_domain_label (Cesar Alonso Guzman Avina) [#615](https://github.com/UC-Davis-molecular-computing/scadnano/pull/615)
- [[d3179a1](https://github.com/UC-Davis-molecular-computing/scadnano/commit/d3179a19d8ee24573d27d28174436f312eb633d0)]: Added unit tests for assigning domain name complements to linear strands (Cesar Alonso Guzman Avina) [#615](https://github.com/UC-Davis-molecular-computing/scadnano/pull/615)
- [[aa1b9b2](https://github.com/UC-Davis-molecular-computing/scadnano/commit/aa1b9b23c48aa59ed67ba1788e8e1ab165614c24)]: updated CONTRIBUTING to mention non-coding steps in recipe for adding new features or fixing bugs (David Doty) [#621](https://github.com/UC-Davis-molecular-computing/scadnano/pull/621)
- [[19cce66](https://github.com/UC-Davis-molecular-computing/scadnano/commit/19cce663178353730634147c7a56e20139b98994)]: closes [#607](https://github.com/UC-Davis-molecular-computing/scadnano/issues/607) (actually last commit closed it but I forgot to tag it) (David Doty) [#621](https://github.com/UC-Davis-molecular-computing/scadnano/pull/621)
- [[6781c3d](https://github.com/UC-Davis-molecular-computing/scadnano/commit/6781c3d58bfb77d866b444777f8f08bb2d3dd9da)]: updated max Dart SDK version in preparation for possibly upgrading to Dart 2.13 (David Doty) [#621](https://github.com/UC-Davis-molecular-computing/scadnano/pull/621)
- [[41b7b74](https://github.com/UC-Davis-molecular-computing/scadnano/commit/41b7b74a457033f6bf531469307210a84f2a5a6d)]: added notes to tutorial suggesting to use autopaste and auto-crossover-joining as suggested in issue [#595](https://github.com/UC-Davis-molecular-computing/scadnano/issues/595), but did not yet re-write tutorial with new screenshots to show in detail how to use those features (David Doty) [#621](https://github.com/UC-Davis-molecular-computing/scadnano/pull/621)
- [[31a9a56](https://github.com/UC-Davis-molecular-computing/scadnano/commit/31a9a564d512ec9d19ebda41dd020be325770349)]: Update design.dart (David Doty) [#621](https://github.com/UC-Davis-molecular-computing/scadnano/pull/621)
- [[7e45b28](https://github.com/UC-Davis-molecular-computing/scadnano/commit/7e45b284ecf11799667d68ba88612c855e148e91)]: removed old requirement about AppUIStateStorableAction in CONTRIBUTING (David Doty) [#621](https://github.com/UC-Davis-molecular-computing/scadnano/pull/621)
- [[fcb29a2](https://github.com/UC-Davis-molecular-computing/scadnano/commit/fcb29a25be64525a368df118446ce6e045da8c1c)]: added sentence describing warning if `UndoableAction` not implemented by an action that changes the design (David Doty) [#621](https://github.com/UC-Davis-molecular-computing/scadnano/pull/621)
- [[474660d](https://github.com/UC-Davis-molecular-computing/scadnano/commit/474660d5904ae3d72e248dda011cb39f45612dc4)]: add test case for selected strands (sarahayu) [#615](https://github.com/UC-Davis-molecular-computing/scadnano/pull/615)
- [[b085c6b](https://github.com/UC-Davis-molecular-computing/scadnano/commit/b085c6ba92d0d7bac8b1422428e1f436624ef7c5)]: closes [#587](https://github.com/UC-Davis-molecular-computing/scadnano/issues/587); make zoom speed controllable (David Doty) [#610](https://github.com/UC-Davis-molecular-computing/scadnano/pull/610)
- [[059a7d5](https://github.com/UC-Davis-molecular-computing/scadnano/commit/059a7d545d7d92fceb63b71738e7dfc2a92eb3ec)]: added note about zoom speed to README (David Doty) [#610](https://github.com/UC-Davis-molecular-computing/scadnano/pull/610)
- [[6f36523](https://github.com/UC-Davis-molecular-computing/scadnano/commit/6f36523be0f50dbb81d7d295332c506f7c7b9ff8)]: Added more linear and circular strand unit tests for assigning domain name complements (Cesar Alonso Guzman Avina) [#615](https://github.com/UC-Davis-molecular-computing/scadnano/pull/615)
- [[dc496c4](https://github.com/UC-Davis-molecular-computing/scadnano/commit/dc496c4c02ff5e25256d6979fd6516e192e5d5c0)]: Added circular unit tests and fixed domain name complement not assigning to circular strands bug (Cesar Alonso Guzman Avina) [#615](https://github.com/UC-Davis-molecular-computing/scadnano/pull/615)
- [[51be5bc](https://github.com/UC-Davis-molecular-computing/scadnano/commit/51be5bcfff620fc23aff1360a2498e6806a3f137)]: fixed bug where zoom speed is not set initially based on stored value (David Doty) [#621](https://github.com/UC-Davis-molecular-computing/scadnano/pull/621)
- [[33f1ec2](https://github.com/UC-Davis-molecular-computing/scadnano/commit/33f1ec2f26b11cc40f9f223753c9bd5c4d456df3)]: added first unit test for oxDNA export and basic middleware function stub to make it compile, and updated files in test subdirectory with annotation to use Dart 2.9 so sound null safety is not checked (David Doty) [#611](https://github.com/UC-Davis-molecular-computing/scadnano/pull/611)
- [[cfa7681](https://github.com/UC-Davis-molecular-computing/scadnano/commit/cfa7681013d22c73d234e19bde6fdcd7d8ca153c)]: closes [#589](https://github.com/UC-Davis-molecular-computing/scadnano/issues/589); export to oxDNA format (David Doty) [#611](https://github.com/UC-Davis-molecular-computing/scadnano/pull/611)
- [[0d57cb7](https://github.com/UC-Davis-molecular-computing/scadnano/commit/0d57cb79a7b5a8e3da084e85a4dbcad76e974b49)]: Update oxdna_export_test.dart (David Doty) [#611](https://github.com/UC-Davis-molecular-computing/scadnano/pull/611)
- [[c5a6000](https://github.com/UC-Davis-molecular-computing/scadnano/commit/c5a6000c6600826f3eabb56be53b9a6b1bfe51e7)]: Update oxdna_export.dart (David Doty) [#611](https://github.com/UC-Davis-molecular-computing/scadnano/pull/611)
- [[5e415d4](https://github.com/UC-Davis-molecular-computing/scadnano/commit/5e415d4ebf2918eda61c29e94ce23dcad1c0980c)]: bumped version (David Doty) [#611](https://github.com/UC-Davis-molecular-computing/scadnano/pull/611)
- [[9df3ac2](https://github.com/UC-Davis-molecular-computing/scadnano/commit/9df3ac27670da21db9f2d78c4c4d8ccc9a2c9b7c)]: Finished adding oxDNA unit tests & implemented adding insertions and deletions to StrandMaker (rishabhmudradi) [#611](https://github.com/UC-Davis-molecular-computing/scadnano/pull/611)
- [[43bd771](https://github.com/UC-Davis-molecular-computing/scadnano/commit/43bd771a7f629f728c2fc94028d1970d52129c28)]: Update export_dna_format.dart (David Doty) [#621](https://github.com/UC-Davis-molecular-computing/scadnano/pull/621)
- [[c400e62](https://github.com/UC-Davis-molecular-computing/scadnano/commit/c400e62cb9c79408ffa8ed119cf84936dbfdd8f4)]: Update oxdna_export_test.dart (sarahayu) [#611](https://github.com/UC-Davis-molecular-computing/scadnano/pull/611)
- [[65f3d1e](https://github.com/UC-Davis-molecular-computing/scadnano/commit/65f3d1ecccc42a4e9fad6a4899f9b7b3961a0e94)]: rename domain name complement reducer and change Strand domains method to memoized getter (sarahayu) [#615](https://github.com/UC-Davis-molecular-computing/scadnano/pull/615)
- [[8645131](https://github.com/UC-Davis-molecular-computing/scadnano/commit/86451312db32e3bd4d9e8c34e994c49d6ad5f862)]: replace all references of domains function to new getter (sarahayu) [#615](https://github.com/UC-Davis-molecular-computing/scadnano/pull/615)
- [[090d28c](https://github.com/UC-Davis-molecular-computing/scadnano/commit/090d28ce0d7c917719936984bfe2d63307742e16)]: described oxDNA export in README (David Doty) [#621](https://github.com/UC-Davis-molecular-computing/scadnano/pull/621)
- [[9a0b3e2](https://github.com/UC-Davis-molecular-computing/scadnano/commit/9a0b3e225a9404e286657e1ffdc68b2c25a6b2d4)]: suggested use of clean.sh script in CONTRIBUTING (David Doty) [#621](https://github.com/UC-Davis-molecular-computing/scadnano/pull/621)
- [[4d8b588](https://github.com/UC-Davis-molecular-computing/scadnano/commit/4d8b5884552412506768ac95d72e2e7d186ab96d)]: add both named unit tests (sarahayu) [#615](https://github.com/UC-Davis-molecular-computing/scadnano/pull/615)
- [[62b12b2](https://github.com/UC-Davis-molecular-computing/scadnano/commit/62b12b24a3d661f744c471ec343bc30497e7212f)]: added unit tests for compute_domain_name_complements and fixed bug when working with named complementary strands (Cesar Alonso Guzman Avina) [#615](https://github.com/UC-Davis-molecular-computing/scadnano/pull/615)
- [[0772383](https://github.com/UC-Davis-molecular-computing/scadnano/commit/07723837205004aac7d192924ff483ad550ca571)]: Fixed bug for strand overlapping and added unit tests for it (Cesar Alonso Guzman Avina) [#615](https://github.com/UC-Davis-molecular-computing/scadnano/pull/615)
- [[e915d99](https://github.com/UC-Davis-molecular-computing/scadnano/commit/e915d997e867736188f1e1af8cfca74ce0b444b7)]: Finished making memoized getters in strand.dart (Cesar Alonso Guzman Avina) [#615](https://github.com/UC-Davis-molecular-computing/scadnano/pull/615)
- [[c3b4b7d](https://github.com/UC-Davis-molecular-computing/scadnano/commit/c3b4b7d63622a34f83a5ccc76d8977cd5bef7a61)]: added Dart 2.9 bound to test files so they run under Dart >=2.12 with null safety off (David Doty) [#615](https://github.com/UC-Davis-molecular-computing/scadnano/pull/615)
- [[7b20fec](https://github.com/UC-Davis-molecular-computing/scadnano/commit/7b20fecee11dd59edc24919173e8991e812bd803)]: moved reducer function to top of file (David Doty) [#615](https://github.com/UC-Davis-molecular-computing/scadnano/pull/615)
- [[8c4a36e](https://github.com/UC-Davis-molecular-computing/scadnano/commit/8c4a36e163ad6e524f22c8b74be11a2da6f49bfa)]: Update design_main_strand.dart (David Doty) [#615](https://github.com/UC-Davis-molecular-computing/scadnano/pull/615)
- [[a0f5866](https://github.com/UC-Davis-molecular-computing/scadnano/commit/a0f5866df9d85f4c9e86ea4aaed02d8b6d5eaf87)]: added action and serializer for AssignDomainNameComplementFromBoundDomains (Cesar Alonso Guzman Avina) [#616](https://github.com/UC-Davis-molecular-computing/scadnano/pull/616)
- [[86554df](https://github.com/UC-Davis-molecular-computing/scadnano/commit/86554dfb2613549799fab3e9dfa1453f58d6ebb0)]: adding reducer code (rishabhmudradi) [#616](https://github.com/UC-Davis-molecular-computing/scadnano/pull/616)
- [[7cd0d88](https://github.com/UC-Davis-molecular-computing/scadnano/commit/7cd0d88a1b21e8ded30f8e9661244f89f29604dc)]: Added logic to assign domain name complement from bound domains reducer (Cesar Alonso Guzman Avina) [#616](https://github.com/UC-Davis-molecular-computing/scadnano/pull/616)
- [[db06ed0](https://github.com/UC-Davis-molecular-computing/scadnano/commit/db06ed0e3617213560c9bb89a596cc917a32471c)]: fixing bug (rishabhmudradi) [#616](https://github.com/UC-Davis-molecular-computing/scadnano/pull/616)
- [[4b1ecf4](https://github.com/UC-Davis-molecular-computing/scadnano/commit/4b1ecf43583934c6f8732f75b7de3df4cbcb2c3f)]: finished adding test cases (rishabhmudradi) [#616](https://github.com/UC-Davis-molecular-computing/scadnano/pull/616)
- [[58391c8](https://github.com/UC-Davis-molecular-computing/scadnano/commit/58391c82358f50cd02544118cf34b3b9a1d3b1ed)]: Merge branch 'dev' into [#592](https://github.com/UC-Davis-molecular-computing/scadnano/issues/592)-add-assign-domain-complement-from-bound-strands- (Rishabh Mudradi) [#615](https://github.com/UC-Davis-molecular-computing/scadnano/pull/615)
- [[5512162](https://github.com/UC-Davis-molecular-computing/scadnano/commit/55121625c9d725867cfd5e917af362d09e8b5c8f)]: Merge branch 'dev' into [#614](https://github.com/UC-Davis-molecular-computing/scadnano/issues/614)-add-assign-domaini-complement-from-bound-domains (Rishabh Mudradi) [#616](https://github.com/UC-Davis-molecular-computing/scadnano/pull/616)
- [[2a22962](https://github.com/UC-Davis-molecular-computing/scadnano/commit/2a22962d43f94b0f6611a4d92056f930f02c4217)]: updating domain getter in oxdna_export (rishabhmudradi) [#615](https://github.com/UC-Davis-molecular-computing/scadnano/pull/615)
- [[ec0f03d](https://github.com/UC-Davis-molecular-computing/scadnano/commit/ec0f03dd2a0249fc6cf6c48946d668eaf24e56bf)]: update domain getter in oxdna_export (rishabhmudradi) [#616](https://github.com/UC-Davis-molecular-computing/scadnano/pull/616)
- [[d913e63](https://github.com/UC-Davis-molecular-computing/scadnano/commit/d913e6318f5a5647da2c0dc6362cf3ba6fd9ea20)]: Merge branch 'dev' into [#614](https://github.com/UC-Davis-molecular-computing/scadnano/issues/614)-add-assign-domaini-complement-from-bound-domains (Rishabh Mudradi) [#616](https://github.com/UC-Davis-molecular-computing/scadnano/pull/616)
- [[9ad91a7](https://github.com/UC-Davis-molecular-computing/scadnano/commit/9ad91a78a14d2568e77821b5f3e931d2dc518e13)]: adding conditional property access when evaluating domain.name (rishabhmudradi) [#617](https://github.com/UC-Davis-molecular-computing/scadnano/pull/617)
- [[e3157da](https://github.com/UC-Davis-molecular-computing/scadnano/commit/e3157da7c38efc0e312be34467f6f3b98c03150f)]: Combined domain name complement from bound domain and strand into one menu item (Cesar Alonso Guzman Avina) [#616](https://github.com/UC-Davis-molecular-computing/scadnano/pull/616)
- [[209ad10](https://github.com/UC-Davis-molecular-computing/scadnano/commit/209ad106f0efb1824452a59d4569b98e989b8dd7)]: deleting assign_domain_name_complement_from_bound_domains from strand.dart (rishabhmudradi) [#616](https://github.com/UC-Davis-molecular-computing/scadnano/pull/616)
- [[7bb1e73](https://github.com/UC-Davis-molecular-computing/scadnano/commit/7bb1e73c6f90ec3ae14cbd8c1485a79b348c26c8)]: Merge branch 'dev' into show-hand-grabbing-cursor-when-pointer-is-able-to-grab-for-click-and-drag-panning (David Doty) [#620](https://github.com/UC-Davis-molecular-computing/scadnano/pull/620)
- [[ada56f3](https://github.com/UC-Davis-molecular-computing/scadnano/commit/ada56f3e4869c50a045538cbb36c5b75d673af72)]: closes [#55](https://github.com/UC-Davis-molecular-computing/scadnano/issues/55): show hand-grabbing cursor when pointer is able to grab for click-and-drag panning (David Doty) [#620](https://github.com/UC-Davis-molecular-computing/scadnano/pull/620)
- [[0c9360b](https://github.com/UC-Davis-molecular-computing/scadnano/commit/0c9360b9d2dacdcbb06d9982db3abc7b176d0aab)]: disable panning when in rope select mode and drawing a rope (David Doty) [#620](https://github.com/UC-Davis-molecular-computing/scadnano/pull/620)
- [[7e148a3](https://github.com/UC-Davis-molecular-computing/scadnano/commit/7e148a3a49a113cc130e78330bb344f6e77732b6)]: changed tab icon to be more open on bottom "helix" (David Doty) [#621](https://github.com/UC-Davis-molecular-computing/scadnano/pull/621)
- [[bd8cb5d](https://github.com/UC-Davis-molecular-computing/scadnano/commit/bd8cb5d8e97a537ec73a6a3364fd0f570140a1a0)]: closes [#614](https://github.com/UC-Davis-molecular-computing/scadnano/issues/614): assign domain complement from bound domains if domains are selected (instead of whole strand) (David Doty) [#616](https://github.com/UC-Davis-molecular-computing/scadnano/pull/616)
- [[af7b67e](https://github.com/UC-Davis-molecular-computing/scadnano/commit/af7b67e683b6473ca2ba0b9718b5110d877c0ac1)]: fixes [#613](https://github.com/UC-Davis-molecular-computing/scadnano/issues/613): fix bug where right-click on DNAEnd raises exception; now context_menu_strand is always called with domain, address, and is_5p specified (David Doty) [#617](https://github.com/UC-Davis-molecular-computing/scadnano/pull/617)
- [[f367ffd](https://github.com/UC-Davis-molecular-computing/scadnano/commit/f367ffd5b1e8a021a0d00d687ff8c0ef78a19051)]: fixed bug where helices_view_order not properly set after deleting selected helices (David Doty) [#621](https://github.com/UC-Davis-molecular-computing/scadnano/pull/621)
- [[48922c3](https://github.com/UC-Davis-molecular-computing/scadnano/commit/48922c3444411657510c3b5816bf3c10c7d2e83f)]: fixed several linter warnings (David Doty) [#621](https://github.com/UC-Davis-molecular-computing/scadnano/pull/621)
- [[b5d6a82](https://github.com/UC-Davis-molecular-computing/scadnano/commit/b5d6a82918d487f48877f575797737e4fdfcb0f5)]: fixed linter warning (David Doty) [#621](https://github.com/UC-Davis-molecular-computing/scadnano/pull/621)
- [[8c7e37e](https://github.com/UC-Davis-molecular-computing/scadnano/commit/8c7e37e50a0ccbf2746569ff07a53eb362130a4e)]: fixed bug with right-click on DNA End ([#613](https://github.com/UC-Davis-molecular-computing/scadnano/issues/613); forgot to uncomment lines that fix it in last PR) (David Doty) [#621](https://github.com/UC-Davis-molecular-computing/scadnano/pull/621)

[Changes][v0.16.1]


<a id="v0.16.0"></a>
## [v0.16.0](https://github.com/UC-Davis-molecular-computing/scadnano/releases/tag/v0.16.0) - 2021-05-23

No major changes to the web interface, but we are bumping the version since there are breaking changes in the corresponding Python package release: https://github.com/UC-Davis-molecular-computing/scadnano-python-package/releases/tag/v0.16.0

## Commits
- [[8a5734b](https://github.com/UC-Davis-molecular-computing/scadnano/commit/8a5734bc6d05a822728d9e2e48bf25b3827718b6)]: Correct coordinate description by swapping x and z (Benjamin Lee) [#601](https://github.com/UC-Davis-molecular-computing/scadnano/pull/601)
- [[76d3c2c](https://github.com/UC-Davis-molecular-computing/scadnano/commit/76d3c2c3f0ced3c9a114ff8e9a7e10e901334058)]: Fixes [#597](https://github.com/UC-Davis-molecular-computing/scadnano/issues/597); remove Helix.pitch and Helix.yaw (Benjamin Lee) [#600](https://github.com/UC-Davis-molecular-computing/scadnano/pull/600)

[Changes][v0.16.0]


<a id="v0.15.3"></a>
## [v0.15.3](https://github.com/UC-Davis-molecular-computing/scadnano/releases/tag/v0.15.3) - 2021-05-08

There are several new features in this release.

# Display strand names, Issue [#576](https://github.com/UC-Davis-molecular-computing/scadnano/issues/576)
If strands are assigned names, then can be optionally displayed in scadnano. They are displayed in the same location as the 5'-most domain name when domain names are displayed.

# Copying strands to system clipboard, Issue [#536](https://github.com/UC-Davis-molecular-computing/scadnano/issues/536)
When strands are copied, this now puts some text on the system clipboard with details about the strands. This was originally done as a feature request ([#536](https://github.com/UC-Davis-molecular-computing/scadnano/issues/536)) to make it easier to gather information about a few strands from a large design and paste them into a text file to visually inspect. However, it also allows us to copy and paste strands between different instances of scadnano; see next feature.

The next few features can make it faster to create designs.

# Strands can be copied from one instance of scadnano and pasted into another, Issue [#590](https://github.com/UC-Davis-molecular-computing/scadnano/issues/590)
Previously, when strands were copied, it only affected internal memory of a scadnano instance. Several scadnano instances (for example, open in different browser tabs) would have their own internal representation of copied strands. The only way to copy strands from one instance of design to another was to copy the strands, then load the new designs in the same running instance of scadnano, then paste them. (issue [#520](https://github.com/UC-Davis-molecular-computing/scadnano/issues/520))

Now that strands are copied to the system clipboard, it is possible to copy strands from one design and paste them into another already open instance of scadnano with a different design. The exact rules governing how this works are a bit esoteric, since the two designs may not have any helix indices in common, for example, but it is similar to pasting from one HelixGroup to another (issue [#249](https://github.com/UC-Davis-molecular-computing/scadnano/issues/249)).

The first time you attempt to paste, the browser will issue a warning, because it needs your permission to access the operating system clipboard to read the information stored there when the strands were copied. Give it permission to read the clipboard.

**Caution:** Whenever there are changes to the design or UI settings, scadnano writes these into your browser's local storage. If you use the same browser to open two different instances of scadnano, they will be writing to the same place. If you want two open instances of scadnano really to have no effect on each other, the best way is to use two different browsers. (Since currently scadnano only supports Chrome and Firefox, those are the only two that could both be used.)

# Join many selected ends by vertical crossovers, Issue [#581](https://github.com/UC-Davis-molecular-computing/scadnano/issues/581)
This can speed up adding many crossovers to a design, especially scaffold crossovers in an DNA origami design. See [#581](https://github.com/UC-Davis-molecular-computing/scadnano/issues/581) for details.

# Autopaste, Issue [#580](https://github.com/UC-Davis-molecular-computing/scadnano/issues/580)
This idea was inspired by [ENSNano](http://www.ens-lyon.fr/ensnano/), which has a similar feature. If strands are copied and pasted, the translate "vector" is recorded (i.e., how many helices up or down were the pasted strands from the original, and how much did the offsets move, and did the forward/reverse orientation change). By pressing Ctrl+Shift+V, strands can be pasted again, with the new pasted positions automatically calculated to move along the same vector. This can speed up creating a large design from many repetitive strands. See [#580](https://github.com/UC-Davis-molecular-computing/scadnano/issues/580) for details.


## Commits
- [[474c087](https://github.com/UC-Davis-molecular-computing/scadnano/commit/474c087d2500bf63f7e0687b780a727c35c2ec44)]: added instructions for running scadnano offline to README and CONTRIBUTING (David Doty) [#594](https://github.com/UC-Davis-molecular-computing/scadnano/pull/594)
- [[32db707](https://github.com/UC-Davis-molecular-computing/scadnano/commit/32db707aa2c2b6bfe67b00096b34a347021103b3)]: Deleted pyodide directory; takes up lots of room and we probably won't ever use it (David Doty) [#594](https://github.com/UC-Davis-molecular-computing/scadnano/pull/594)
- [[03776aa](https://github.com/UC-Davis-molecular-computing/scadnano/commit/03776aa759980219438fb4a7aa8c3f55a764165b)]: Update CONTRIBUTING.md (David Doty) [#594](https://github.com/UC-Davis-molecular-computing/scadnano/pull/594)
- [[2f6c855](https://github.com/UC-Davis-molecular-computing/scadnano/commit/2f6c855d56eedbb350b3c8016e950523f51e2b8f)]: Update CONTRIBUTING.md (David Doty) [#594](https://github.com/UC-Davis-molecular-computing/scadnano/pull/594)
- [[4f3db7c](https://github.com/UC-Davis-molecular-computing/scadnano/commit/4f3db7cffecc0b67b05818e89409547ba23c519f)]: Update CONTRIBUTING.md (David Doty) [#594](https://github.com/UC-Davis-molecular-computing/scadnano/pull/594)
- [[6e12f2b](https://github.com/UC-Davis-molecular-computing/scadnano/commit/6e12f2b2a168868ced1e1e391206cf868954c693)]: Fixes [#536](https://github.com/UC-Davis-molecular-computing/scadnano/issues/536); copy strand details to clipboard as human-readable text ([#578](https://github.com/UC-Davis-molecular-computing/scadnano/issues/578)) (Benjamin Lee) [#578](https://github.com/UC-Davis-molecular-computing/scadnano/pull/578)
- [[e74a78a](https://github.com/UC-Davis-molecular-computing/scadnano/commit/e74a78ae61c23b5750093c7b01bb6b00ec321941)]: Bump version to 0.15.3 (Benjamin Lee) [#594](https://github.com/UC-Davis-molecular-computing/scadnano/pull/594)
- [[03a5aec](https://github.com/UC-Davis-molecular-computing/scadnano/commit/03a5aecf38d58d83e46679f982749a6029119476)]: added tip about Chrome extension "Downloads Overwrite Already Existing Files" to tutorial (David Doty) [#594](https://github.com/UC-Davis-molecular-computing/scadnano/pull/594)
- [[67214c4](https://github.com/UC-Davis-molecular-computing/scadnano/commit/67214c4eb37646a87dfa1c0e521fa4f1f0a574ea)]: added table of contents to CONTRIBUTING (David Doty) [#594](https://github.com/UC-Davis-molecular-computing/scadnano/pull/594)
- [[a51b8f3](https://github.com/UC-Davis-molecular-computing/scadnano/commit/a51b8f3e9cf0f5fbc0e795ea1f18ec84668470bc)]: closes [#576](https://github.com/UC-Davis-molecular-computing/scadnano/issues/576): display strand names (David Doty) [#582](https://github.com/UC-Davis-molecular-computing/scadnano/pull/582)
- [[79eba60](https://github.com/UC-Davis-molecular-computing/scadnano/commit/79eba608f126b5cbe7723091b981cbdd4fe4f2da)]: closes [#581](https://github.com/UC-Davis-molecular-computing/scadnano/issues/581) ; add Edit menu item "Join selected ends by crossovers" (David Doty) [#583](https://github.com/UC-Davis-molecular-computing/scadnano/pull/583)
- [[3706382](https://github.com/UC-Davis-molecular-computing/scadnano/commit/3706382a6e2adeaf27eafadf2ef766424015184a)]: rearranged JoinStrandsByMultipleCrossovers action to have no information about ends to join, to push that complex logic from view code into the reducer (David Doty) [#583](https://github.com/UC-Davis-molecular-computing/scadnano/pull/583)
- [[2e9dd06](https://github.com/UC-Davis-molecular-computing/scadnano/commit/2e9dd06861655c21bd4678e96bb1ad2351535f93)]: added basic (but incomplete) unit tests for JoinStrandsByMultipleCrossovers action (David Doty) [#583](https://github.com/UC-Davis-molecular-computing/scadnano/pull/583)
- [[c712bd9](https://github.com/UC-Davis-molecular-computing/scadnano/commit/c712bd922b6644f24be9cedacbb64a8dacafe066)]: refactored response to Ctrl+C to use Actions (previously was doing hacky updates of member variable of view/Design class) (David Doty) [#593](https://github.com/UC-Davis-molecular-computing/scadnano/pull/593)
- [[6cc04b9](https://github.com/UC-Davis-molecular-computing/scadnano/commit/6cc04b9a692dd07f1bf952f217012bd2cd86b1d1)]: closes [#580](https://github.com/UC-Davis-molecular-computing/scadnano/issues/580); autopaste: paste strand with translation auto-calculated from last paste (David Doty) [#593](https://github.com/UC-Davis-molecular-computing/scadnano/pull/593)
- [[da9cbd0](https://github.com/UC-Davis-molecular-computing/scadnano/commit/da9cbd0eff9b33f83290811b3049c0942fb22d24)]: beefed up unit tests for autopaste to test that pasted strands are in correct positions (David Doty) [#593](https://github.com/UC-Davis-molecular-computing/scadnano/pull/593)
- [[1e59160](https://github.com/UC-Davis-molecular-computing/scadnano/commit/1e59160da82494d51b8af2a003a1fe2f6e394dd5)]: fixed bugs related to keeping strand color when autopasting, and a bad assertion when pasting that caused a crash if no copy was just done, and invalid behavior where copy buffer is unecessarily cleared when pressing Esc (David Doty) [#593](https://github.com/UC-Davis-molecular-computing/scadnano/pull/593)
- [[87e056a](https://github.com/UC-Davis-molecular-computing/scadnano/commit/87e056a3a3102a5ccfb704b9586cf07b57038bc5)]: Update strands_copy_info_autopaste_reducer.dart (David Doty) [#593](https://github.com/UC-Davis-molecular-computing/scadnano/pull/593)
- [[972a7bc](https://github.com/UC-Davis-molecular-computing/scadnano/commit/972a7bc440c903377f1a64e705b463e93a7397c4)]: fixed ability to paste strands from one HelixGroup into another (David Doty) [#593](https://github.com/UC-Davis-molecular-computing/scadnano/pull/593)
- [[3378553](https://github.com/UC-Davis-molecular-computing/scadnano/commit/3378553c9ba038422676d50a64d5077b2b2efd7f)]: removed CopySelectedObjectTextToSystemClipboard action and just using CopySelectedStrands action now (David Doty) [#593](https://github.com/UC-Davis-molecular-computing/scadnano/pull/593)
- [[553dbe1](https://github.com/UC-Davis-molecular-computing/scadnano/commit/553dbe1c6d39649738d06a13d835e756fbeeaa74)]: fixed bug where strands could not be copied in rope select mode (David Doty) [#594](https://github.com/UC-Davis-molecular-computing/scadnano/pull/594)
- [[4844b3a](https://github.com/UC-Davis-molecular-computing/scadnano/commit/4844b3a17669bda86d3c28f81643782047f1797a)]: Merge branch 'dev' into repeated-strand-paste-without-mouse-click (David Doty) [#593](https://github.com/UC-Davis-molecular-computing/scadnano/pull/593)
- [[2611e89](https://github.com/UC-Davis-molecular-computing/scadnano/commit/2611e899846908ce76c0c345bb033e95920e669d)]: fixed bug where strand, domain, and loopout names altered with web interface were not being saved (David Doty) [#594](https://github.com/UC-Davis-molecular-computing/scadnano/pull/594)
- [[25fa451](https://github.com/UC-Davis-molecular-computing/scadnano/commit/25fa4519069062c2d5d9cd34a91c3744485ef8a9)]: closes [#590](https://github.com/UC-Davis-molecular-computing/scadnano/issues/590) ; paste strands from separate instance of scadnano (David Doty) [#593](https://github.com/UC-Davis-molecular-computing/scadnano/pull/593)
- [[17d3a4f](https://github.com/UC-Davis-molecular-computing/scadnano/commit/17d3a4f8fe1ca6561129d4ad4abc18690b8bbedb)]: updated some comment docs in actions.dart (David Doty) [#594](https://github.com/UC-Davis-molecular-computing/scadnano/pull/594)
- [[54951dd](https://github.com/UC-Davis-molecular-computing/scadnano/commit/54951dd971e44151be8166fb6707956d59d25bf8)]: fixed bug where DNA ends and HelixGroups could not be moved by dragging (David Doty) [#594](https://github.com/UC-Davis-molecular-computing/scadnano/pull/594)

[Changes][v0.15.3]


<a id="v0.15.2"></a>
## [v0.15.2](https://github.com/UC-Davis-molecular-computing/scadnano/releases/tag/v0.15.2) - 2021-02-10

## Commits
- [[dd59b08](https://github.com/UC-Davis-molecular-computing/scadnano/commit/dd59b082a8cf12c4cd50112446a321f6f9114c93)]: bumped version to 0.15.2 (David Doty) [#575](https://github.com/UC-Davis-molecular-computing/scadnano/pull/575)
- [[265e7d8](https://github.com/UC-Davis-molecular-computing/scadnano/commit/265e7d86cc1822b2c3e547de690cbe0abe9d7c27)]: Fixes [#547](https://github.com/UC-Davis-molecular-computing/scadnano/issues/547); Use Sketch instead of Chrome picker (Benjamin Lee) [#568](https://github.com/UC-Davis-molecular-computing/scadnano/pull/568)
- [[419e2d0](https://github.com/UC-Davis-molecular-computing/scadnano/commit/419e2d03b08597e4ff7a72721abfd269f1acea6c)]: Fixes [#571](https://github.com/UC-Davis-molecular-computing/scadnano/issues/571); fix workflow/links for older versions (Benjamin Lee) [#572](https://github.com/UC-Davis-molecular-computing/scadnano/pull/572)
- [[e61e116](https://github.com/UC-Davis-molecular-computing/scadnano/commit/e61e11682d034175d62da10387073d769e9fb657)]: Fixes [#573](https://github.com/UC-Davis-molecular-computing/scadnano/issues/573); Fix bug with selecting empty helix group ([#574](https://github.com/UC-Davis-molecular-computing/scadnano/issues/574)) (Benjamin Lee) [#574](https://github.com/UC-Davis-molecular-computing/scadnano/pull/574)

[Changes][v0.15.2]


<a id="v0.15.1"></a>
## [v0.15.1](https://github.com/UC-Davis-molecular-computing/scadnano/releases/tag/v0.15.1) - 2021-01-15

Not much new, mainly this release is to alter the text the user sees when first loading the page to clarify that scadnano is a separate project from cadnano.

## Commits
- [[253436d](https://github.com/UC-Davis-molecular-computing/scadnano/commit/253436d5e94d669bf41cf6a8dc38dbb413020398)]: bumped version to 0.15.1 (David Doty) [#567](https://github.com/UC-Davis-molecular-computing/scadnano/pull/567)
- [[bf76f48](https://github.com/UC-Davis-molecular-computing/scadnano/commit/bf76f486ce772450afbfbb130fee88cab0ce55a7)]: fixed bug where slice bar reducer was assuming a design is loaded and getting null error if no design is loaded (David Doty) [#567](https://github.com/UC-Davis-molecular-computing/scadnano/pull/567)
- [[54418de](https://github.com/UC-Davis-molecular-computing/scadnano/commit/54418deb6c4e2af76a151836b4a3a4298725139d)]: Update tutorial.md (David Doty) [#567](https://github.com/UC-Davis-molecular-computing/scadnano/pull/567)
- [[4fa22f1](https://github.com/UC-Davis-molecular-computing/scadnano/commit/4fa22f15f0ee340b11e66528182da7717b965bc9)]: added to message shown if no design is loaded, which user sees when loading scadnano for first time, a note clarifying difference between scadnano and cadnano; also added an About button under Help menu, which also explains difference between scadnano and cadnano (David Doty) [#567](https://github.com/UC-Davis-molecular-computing/scadnano/pull/567)
- [[04b8010](https://github.com/UC-Davis-molecular-computing/scadnano/commit/04b80107dc80da1ffb64658b7d3b54dd9f5bb11c)]: Update README.md (David Doty) [#567](https://github.com/UC-Davis-molecular-computing/scadnano/pull/567)
- [[9d0b3a1](https://github.com/UC-Davis-molecular-computing/scadnano/commit/9d0b3a1db58ef183d8a8fae7e55fbe90173cbd17)]: added to README a link to API docs discussion of cadnano export issues (David Doty) [#567](https://github.com/UC-Davis-molecular-computing/scadnano/pull/567)
- [[7151e3f](https://github.com/UC-Davis-molecular-computing/scadnano/commit/7151e3f654e852ba463ea06dc43793064cac9479)]: fixed typo in reference to 5' ends in tutorial (David Doty) [#567](https://github.com/UC-Davis-molecular-computing/scadnano/pull/567)
- [[239cbe4](https://github.com/UC-Davis-molecular-computing/scadnano/commit/239cbe474f7f1be175211238333b70716e1cc6fb)]: bug fix: in deletion and insertion edit mode, added Mac Cmd+click to enable adding deletions/insertions to multiple helices with one click (David Doty) [#567](https://github.com/UC-Davis-molecular-computing/scadnano/pull/567)

[Changes][v0.15.1]


<a id="v0.15.0"></a>
## [v0.15.0](https://github.com/UC-Davis-molecular-computing/scadnano/releases/tag/v0.15.0) - 2021-01-14

Bumped version to keep up with Python package: https://github.com/UC-Davis-molecular-computing/scadnano-python-package/releases/tag/v0.15.0 but there are no breaking changes in the web interface. The breaking change in the Python package was to remove the field `Strand.idt.name` and use `Strand.name` instead. This should not affect the web interface (though it will affect the JSON output with idt fields).

## Edit strand/domain/loopout names

Can now edit strand, domain, and loopout names by right-clicking:

![image](https://user-images.githubusercontent.com/19274365/104643782-c01eea00-5661-11eb-8adc-254ad19a34e4.png)

![image](https://user-images.githubusercontent.com/19274365/104643811-d0cf6000-5661-11eb-918f-7b9b0076a186.png)

## Backbone edit mode removed

Backbone edit mode had two main functionalities:

1. Displaying helices backbone angles. This can now be done by using the slice bar (see below).
2. Displaying strand and helices data in the footer. This can now be done by enabling in the menu *View&rarr;Display strand and helix details in footer*.

With this change, users no longer need to "disable" editing by switching from an edit mode to backbone edit mode just to view backbone angles or footer data.


## Slice Bar

The web interface now provides a "slice bar", which users can drag and move to display the DNA backbone angle of all helices (in a helix group) at a particular offset.

![slice-bar](https://user-images.githubusercontent.com/31255679/103372372-b6ed2500-4a86-11eb-8a50-6384bbaeb35a.gif)

## Display strand and helix details in footer

The footer (bottom of the screen) displays details about the design based on where the cursor is located. If the cursor is on a helix, the helix index and cursor's base offset location is displayed. If the cursor is on a strand, then the strand details will also be displayed.

![footer-details](https://user-images.githubusercontent.com/31255679/103373019-9aea8300-4a88-11eb-9027-f56c3a724df9.gif)


## Commits
- [[fef5cf0](https://github.com/UC-Davis-molecular-computing/scadnano/commit/fef5cf0f76192236a2de7a743e32643f04c69193)]: Fixes [#541](https://github.com/UC-Davis-molecular-computing/scadnano/issues/541); enable slice bar to show helix rolls (Benjamin Lee) [#564](https://github.com/UC-Davis-molecular-computing/scadnano/pull/564)
- [[c1e32b7](https://github.com/UC-Davis-molecular-computing/scadnano/commit/c1e32b7040710c47249bdddfcaf85cd086baffa7)]: added Autostaple/Autobreak to README (David Doty) [#565](https://github.com/UC-Davis-molecular-computing/scadnano/pull/565)
- [[78ee01c](https://github.com/UC-Davis-molecular-computing/scadnano/commit/78ee01c9155554f455cff64e1cbdfe95711bdf27)]: closes [#477](https://github.com/UC-Davis-molecular-computing/scadnano/issues/477); add ability to edit strand/domain/loopout names by right-clicking (David Doty) [#558](https://github.com/UC-Davis-molecular-computing/scadnano/pull/558)
- [[b59d436](https://github.com/UC-Davis-molecular-computing/scadnano/commit/b59d436d0ac4c6f25e23b7d373cee9d492305e94)]: reduced context menu font size now that strand context menu is getting large (band-aid until we fix issue [#557](https://github.com/UC-Davis-molecular-computing/scadnano/issues/557)) (David Doty) [#565](https://github.com/UC-Davis-molecular-computing/scadnano/pull/565)
- [[5fa2f1e](https://github.com/UC-Davis-molecular-computing/scadnano/commit/5fa2f1e9b466dd6bb2f37b707e33bdf53fe49e3c)]: closes [#560](https://github.com/UC-Davis-molecular-computing/scadnano/issues/560); remove IDT name field; now Strand.name is the official name of the strand; bumped minor version since this is a breaking change in the Python package (David Doty) [#563](https://github.com/UC-Davis-molecular-computing/scadnano/pull/563)
- [[b6fd185](https://github.com/UC-Davis-molecular-computing/scadnano/commit/b6fd1859cd01c285415dca230c70411945ad2185)]: Merge branch 'dev' into dev-issue-541-slice-bar (Benjamin Lee) [#564](https://github.com/UC-Davis-molecular-computing/scadnano/pull/564)
- [[bc8c745](https://github.com/UC-Davis-molecular-computing/scadnano/commit/bc8c74554b7dfbae87f03a19df86b6ed6dd3b369)]: Fix slice bar height and position (Benjamin Lee) [#564](https://github.com/UC-Davis-molecular-computing/scadnano/pull/564)
- [[d0b0c2d](https://github.com/UC-Davis-molecular-computing/scadnano/commit/d0b0c2d9cd949978c506b79f3938c6e0a4a8b685)]: Remove backbone mode and adjust slice bar on load (Benjamin Lee) [#564](https://github.com/UC-Davis-molecular-computing/scadnano/pull/564)
- [[5871936](https://github.com/UC-Davis-molecular-computing/scadnano/commit/58719365559752ca0080f40942098c74b800de9a)]: Merge branch 'dev' into dev-issue-541-slice-bar (Benjamin Lee) [#564](https://github.com/UC-Davis-molecular-computing/scadnano/pull/564)
- [[4b9b490](https://github.com/UC-Davis-molecular-computing/scadnano/commit/4b9b4901da0ae31b70bb30c1a41cde6616014aa6)]: Remove side helix rolls when slice bar inactive (Benjamin Lee) [#564](https://github.com/UC-Davis-molecular-computing/scadnano/pull/564)
- [[fb1b200](https://github.com/UC-Davis-molecular-computing/scadnano/commit/fb1b200d8d65e4940db1c2d250a484fe4e74223a)]: closes [#517](https://github.com/UC-Davis-molecular-computing/scadnano/issues/517): re-make tutorial to be consistent with version 0.14.0 (David Doty) [#565](https://github.com/UC-Davis-molecular-computing/scadnano/pull/565)
- [[7072a83](https://github.com/UC-Davis-molecular-computing/scadnano/commit/7072a8334d4498985c7a9941443626999829749e)]: added note to tutorial about how displayed filename in browser tab is not updated after saving (David Doty) [#565](https://github.com/UC-Davis-molecular-computing/scadnano/pull/565)
- [[c9d19a1](https://github.com/UC-Davis-molecular-computing/scadnano/commit/c9d19a126ee7308b3de5d9647885d41b9a3b21a9)]: added suggestion on tutorial for undoing accidental select all text in browser when not in select mode (David Doty) [#565](https://github.com/UC-Davis-molecular-computing/scadnano/pull/565)
- [[d7311c4](https://github.com/UC-Davis-molecular-computing/scadnano/commit/d7311c4e1c0ca834f4b99113ef89810cf3739592)]: added a few images for ligate (David Doty) [#565](https://github.com/UC-Davis-molecular-computing/scadnano/pull/565)
- [[8f4f518](https://github.com/UC-Davis-molecular-computing/scadnano/commit/8f4f5186ce238a8c22490d7a77b6464367bfb109)]: Update tutorial.md (David Doty) [#565](https://github.com/UC-Davis-molecular-computing/scadnano/pull/565)
- [[a5f1d4a](https://github.com/UC-Davis-molecular-computing/scadnano/commit/a5f1d4a8b37f165b13e00f9c108950d131fecc2d)]: Update tutorial.md (David Doty) [#565](https://github.com/UC-Davis-molecular-computing/scadnano/pull/565)
- [[21ac895](https://github.com/UC-Davis-molecular-computing/scadnano/commit/21ac89503362f33c46eebc1a21cbb14b201c2bea)]: added screenshot of Excel spreadsheet (David Doty) [#565](https://github.com/UC-Davis-molecular-computing/scadnano/pull/565)
- [[a2fbaca](https://github.com/UC-Davis-molecular-computing/scadnano/commit/a2fbacadf2389c75fe2fcb049b88bd309459f6f5)]: changed relative link to tutorial design 24_helix_rectangle.sc file and added instructions for downloading raw file (David Doty) [#565](https://github.com/UC-Davis-molecular-computing/scadnano/pull/565)
- [[2359662](https://github.com/UC-Davis-molecular-computing/scadnano/commit/235966287321a4fb75062b112bed93ec40775484)]: added information to tutorial about M13 variants and rotation (David Doty) [#565](https://github.com/UC-Davis-molecular-computing/scadnano/pull/565)
- [[2e97da3](https://github.com/UC-Davis-molecular-computing/scadnano/commit/2e97da3f050d494d6c45d797e10fb3f73520cfc9)]: Update tutorial.md (David Doty) [#565](https://github.com/UC-Davis-molecular-computing/scadnano/pull/565)
- [[82a6a49](https://github.com/UC-Davis-molecular-computing/scadnano/commit/82a6a49f8b5643b38b9b400a6b5e730a92684f49)]: added tutorial link to IDT 96-well plate page (David Doty) [#565](https://github.com/UC-Davis-molecular-computing/scadnano/pull/565)
- [[e8eb1ee](https://github.com/UC-Davis-molecular-computing/scadnano/commit/e8eb1ee3010876e075011e66a24b6f986269aa59)]: Update tutorial.md (David Doty) [#565](https://github.com/UC-Davis-molecular-computing/scadnano/pull/565)
- [[0f819cf](https://github.com/UC-Davis-molecular-computing/scadnano/commit/0f819cf93abf855bb3c7560cc2b3bc929eae0499)]: Update tutorial.md (David Doty) [#565](https://github.com/UC-Davis-molecular-computing/scadnano/pull/565)
- [[53474ea](https://github.com/UC-Davis-molecular-computing/scadnano/commit/53474ea7c8070cd08c367f775fcef8d259badb5c)]: fixed typo referring to incorrect helix index (David Doty) [#565](https://github.com/UC-Davis-molecular-computing/scadnano/pull/565)
- [[fa3c6de](https://github.com/UC-Davis-molecular-computing/scadnano/commit/fa3c6de76c203754fd8dc8c1ed94be265da25750)]: Update tutorial.md (David Doty) [#565](https://github.com/UC-Davis-molecular-computing/scadnano/pull/565)
- [[abbd483](https://github.com/UC-Davis-molecular-computing/scadnano/commit/abbd483a4118f110d9d71428a6a84e62d7416527)]: Update tutorial.md (David Doty) [#565](https://github.com/UC-Davis-molecular-computing/scadnano/pull/565)
- [[8701c86](https://github.com/UC-Davis-molecular-computing/scadnano/commit/8701c86dc29479e73d0d05d2092df3a4fee37bbc)]: fixed typo in referring to View menu instead of Edit menu; added link to Excel exported file with DNA sequences (David Doty) [#565](https://github.com/UC-Davis-molecular-computing/scadnano/pull/565)
- [[f218352](https://github.com/UC-Davis-molecular-computing/scadnano/commit/f218352f93a6ea4e005b2cde5f623b4b26468608)]: added note to tutorial pointing out that extra bases are ignored when assigning DNA sequence to strand, and that M13 will have a loopout in reality that is not displayed in scadnano (David Doty) [#565](https://github.com/UC-Davis-molecular-computing/scadnano/pull/565)
- [[8c20abd](https://github.com/UC-Davis-molecular-computing/scadnano/commit/8c20abdbb2b01210942a14233af842a8153b2b03)]: added section for nicks (David Doty) [#565](https://github.com/UC-Davis-molecular-computing/scadnano/pull/565)
- [[d866186](https://github.com/UC-Davis-molecular-computing/scadnano/commit/d8661862d8529cfc2466279a48cfb7bdc5c36d0e)]: Update tutorial.md (David Doty) [#565](https://github.com/UC-Davis-molecular-computing/scadnano/pull/565)

[Changes][v0.15.0]


<a id="v0.14.0"></a>
## [v0.14.0](https://github.com/UC-Davis-molecular-computing/scadnano/releases/tag/v0.14.0) - 2020-12-25

No changes, but we're bumping the version number up to 0.14.0 to keep with Python package, which had some breaking changes; see https://github.com/UC-Davis-molecular-computing/scadnano-python-package/releases/tag/v0.14.0.

## Commits
- [[1373e28](https://github.com/UC-Davis-molecular-computing/scadnano/commit/1373e28bb0547a008dc12ea98ced5ad1358abfe2)]: bumped minor version (though no breaking changes to the web interface) to keep with scadnano Python package, which added some breaking changes to the Python API (David Doty) [#556](https://github.com/UC-Davis-molecular-computing/scadnano/pull/556)

[Changes][v0.14.0]


<a id="v0.13.4"></a>
## [v0.13.4](https://github.com/UC-Davis-molecular-computing/scadnano/releases/tag/v0.13.4) - 2020-12-24

# Circular strands
Circular strands are now supported. (See [#5](https://github.com/UC-Davis-molecular-computing/scadnano/issues/5).)

![image](https://user-images.githubusercontent.com/19274365/103102990-a0048980-45d3-11eb-88d4-b580fb537f70.png)

They are created in two ways in the web interface: by ligating a strand whose 5' and 3' ends are adjacent, and by adding a crossover from a strand's 5' end to its 3' end.

Circular strands are convenient for the intermediate steps of a design, allowing one to add crossovers and ligate nicks without worrying whether it will create a circular strand.

However, in general, it is not recommended that a final design have circular strands. In particular, there are aspects of scadnano, such as naming conventions for strands and conventions for assigning DNA sequences, that assume the strand has a 5' and 3' end. Under the hood, the domains of a circular strand are still listed in some order, with the same constraint as before that a strand cannot begin or end with a loopout; see [#34](https://github.com/UC-Davis-molecular-computing/scadnano/issues/34). In particular, this means a circular strand must have at least one crossover; it cannot be all loopouts linking the domains.

It is recommended, particularly before assigning DNA sequences, to linearize all circular strands (i.e., add a nick to break some domain into two, or remove a crossover somewhere). This includes even strands such as those representing M13 that are naturally circular. Otherwise the effect of assigning a DNA sequence is undefined. Operations that circularize and linearize strands with DNA sequences already assigned are similarly undefined and may change the DNA sequence in unexpected ways.

# Autostaple and Autobreak
This is an EXPERIMENTAL feature that that has been requested by several users; see [#80](https://github.com/UC-Davis-molecular-computing/scadnano/issues/80). They are both available under the Edit menu. Briefly, once you draw the scaffold, you can click Autostaple to create a small number of very long, circular staple "precursor" strands that have all the staple crossovers that will be in the design, but none of the nicks. You can then click Autobreak to add nicks to these precursors to turn them into reasonable-length staples.

Both of the algorithms work by simply exporting the design to [cadnano v2](https://github.com/douglaslab/cadnano2), running Autostaple/Autobreak in cadnano, then importing the design back. This implies a few things to be wary of:

1. scadnano designs must be exportable to cadnano v2. This means no loopouts or other features not supported by cadnano: scaffolds forward/reverse depends on the parity of the helix, etc.; see https://scadnano-python-package.readthedocs.io/en/latest/#interoperability-cadnano-v2

2. cadnano seems to run Autostaple fairly stably, but Autobreak crashes on many designs. Since scadnano is simply calling the cadnano code for both, scadnano Autobreak will not work on these designs either. We do not understand the Autobreak algorithm cadnano runs well enough to say what properties of a design cause Autobreak to crash.

3. cadnano v2's Autobreak ignores the "target length" parameter in the GUI interface and simply uses the value 35, whereas scadnano passes the user-specified target length to the underlying algorithm. So behavior will be slightly different between them. To reproduce the exact behavior of cadnano v2, use the value 35 for this parameter.

In the future, we may remove support for Autostaple/Autobreak, or replace them with a different algorithm than the one cadnano uses.

(Dave Doty speaking here) My personal opinion of these algorithms is this: They are good for getting started *very* quickly to get a design, such as in a lab instructional setting. However, my personal experience with designing DNA origami for real research projects is that the "*draw the first draft of the staples*" step takes a very small amount of time compared to tweaking the design afterward. This isn't to say there is no place for algorithms to help with deciding where to place crossovers and nicks. There *are* many research discoveries in the past decade, including ongoing excellent work from the Douglas lab, who maintain cadnano, e.g., poster p200 here: https://www2.cs.duke.edu/FNANO18/FNANO18schedule.pdf, on good algorithms to choose crossover and nick positions.

However, at the current time, we are far from a point-and-click algorithm for creating arbitrary reliable DNA origami from such a high-level specification without further tweaking. With lattice-based designs, much of this reasoning can be automated. Nevertheless, if on a real research project you feel the need to design a new DNA origami, rather than simply copy one of the hundreds of proven designs from the literature, then it means you need something to be different about it, and that may include needing crossovers and nicks to be in different positions than what is programmed by default into an algorithm. In other words, I believe most users fall into one of two camps, neither of which needs algorithms to design the DNA origami:

1. Novices who are happy to use a proven design already existing in the literature.
2. Experts who want to control crossovers and nicks precisely based on constraints inexpressible in current algorithms.

One of the reasons copy/paste was one of the first features implemented in scadnano is that, although it takes longer than just pressing two buttons, for many designs, the staple patterns are repetitive enough that it doesn't take *that* long (a few minutes) to just draw a few types of staples that can be copy/pasted to fill in the whole design. Although this takes longer, it gives more control over what is happening. [**UPDATE:** This is particularly fast when using these two features: [Autopaste](https://github.com/UC-Davis-molecular-computing/scadnano/issues/580) and [Join selected ends by crossovers](https://github.com/UC-Davis-molecular-computing/scadnano/issues/581).]

That said, there is a place for heuristic calculations to save some of the work of making such decisions. We will monitor the state of current research on robust automated placement of crossovers/nicks, and perhaps in the future replace the current algorithms with something else.

## Commits
- [[8a80e26](https://github.com/UC-Davis-molecular-computing/scadnano/commit/8a80e2668f15dbff803a7dbb4eebd9d6e93a5a29)]: explained why helices look different in grid images than in side view (David Doty) [#555](https://github.com/UC-Davis-molecular-computing/scadnano/pull/555)
- [[7cfda72](https://github.com/UC-Davis-molecular-computing/scadnano/commit/7cfda723080e3f515867ba93163053de70b4c3bc)]: added note to CONTRIBUTING about global variables being disallowed in view rendering code but allowed (and encouraged for performance) in event handling code (David Doty) [#555](https://github.com/UC-Davis-molecular-computing/scadnano/pull/555)
- [[dfcd505](https://github.com/UC-Davis-molecular-computing/scadnano/commit/dfcd5057b28553c0eb27f1b84ab591464c778526)]: Update CONTRIBUTING.md (David Doty) [#555](https://github.com/UC-Davis-molecular-computing/scadnano/pull/555)
- [[94dc3d7](https://github.com/UC-Davis-molecular-computing/scadnano/commit/94dc3d72ff1a67f98595ce98c395ac1b5d47eed8)]: Update CONTRIBUTING.md (David Doty) [#555](https://github.com/UC-Davis-molecular-computing/scadnano/pull/555)
- [[ee1c394](https://github.com/UC-Davis-molecular-computing/scadnano/commit/ee1c394440999108d602566c6599bc831f2eca5c)]: Fixes [#548](https://github.com/UC-Davis-molecular-computing/scadnano/issues/548); color picker displays correct initial color (Benjamin Lee) [#549](https://github.com/UC-Davis-molecular-computing/scadnano/pull/549)
- [[3a79899](https://github.com/UC-Davis-molecular-computing/scadnano/commit/3a798997736d130bada5bc248b6e5bed74c38bec)]: closes [#5](https://github.com/UC-Davis-molecular-computing/scadnano/issues/5); add support for circular strands (David Doty) [#550](https://github.com/UC-Davis-molecular-computing/scadnano/pull/550)
- [[a74f94a](https://github.com/UC-Davis-molecular-computing/scadnano/commit/a74f94a37fa80e39985606dd7275dbccb2de434e)]: bumped version (David Doty) [#555](https://github.com/UC-Davis-molecular-computing/scadnano/pull/555)
- [[2867c57](https://github.com/UC-Davis-molecular-computing/scadnano/commit/2867c5763cd4e18bfa8aaba31269b49d291e67a4)]: documented circular strands in README (David Doty) [#555](https://github.com/UC-Davis-molecular-computing/scadnano/pull/555)
- [[5de2942](https://github.com/UC-Davis-molecular-computing/scadnano/commit/5de2942a5e0d00ba1d1226e79ace4016e3a841b8)]: minor cleanup (David Doty) [#555](https://github.com/UC-Davis-molecular-computing/scadnano/pull/555)
- [[fafd9cc](https://github.com/UC-Davis-molecular-computing/scadnano/commit/fafd9cc036326a13a38e090902564e44b529c85e)]: changed name of Strand method to output idt name (David Doty) [#555](https://github.com/UC-Davis-molecular-computing/scadnano/pull/555)
- [[f31d2d9](https://github.com/UC-Davis-molecular-computing/scadnano/commit/f31d2d99d3be4744dced9b960f43a487e4b11285)]: in select or rope select mode, changed menu word "Select:" to "Selectable:" for different selection modes (David Doty) [#555](https://github.com/UC-Davis-molecular-computing/scadnano/pull/555)
- [[82fe906](https://github.com/UC-Davis-molecular-computing/scadnano/commit/82fe90663f6e31dbd8167ec0654cc798fb82eded)]: Fixes [#80](https://github.com/UC-Davis-molecular-computing/scadnano/issues/80); autostaple and autobreak (Benjamin Lee) [#554](https://github.com/UC-Davis-molecular-computing/scadnano/pull/554)

[Changes][v0.13.4]


<a id="v0.13.3"></a>
## [v0.13.3](https://github.com/UC-Davis-molecular-computing/scadnano/releases/tag/v0.13.3) - 2020-12-09

## Copy/paste across designs

Users can now copy strands, load a new design in the same browser window, and then paste those strands.

![copy-paste-across-design](https://user-images.githubusercontent.com/31255679/101793852-16c16300-3abb-11eb-9e02-1ad8a2cafdcd.gif)

## Row-major and column-major order of export of strands 

When exporting DNA sequences, previously the strand sequences were exported in the order the strands appear in the JSON. You can now specify a few other orderings:, row-major (i.e., lexicographically compared helix, then offset) column-major (lexicographically compared offset, then helix) of:

- 5' ends
- 3' ends
- minimum of 5' or 3' end
- start offset of top-left domain (i.e., domain that is on the minimum-index helix, which is leftmost among all such domains)

## Commits
- [[0ba5874](https://github.com/UC-Davis-molecular-computing/scadnano/commit/0ba5874a9f21817061a559d5de3836e23ee7a6b5)]: Fixes [#521](https://github.com/UC-Davis-molecular-computing/scadnano/issues/521); Fix deprecation warning on Release action (Benjamin Lee) [#528](https://github.com/UC-Davis-molecular-computing/scadnano/pull/528)
- [[f0c92b4](https://github.com/UC-Davis-molecular-computing/scadnano/commit/f0c92b44bb1b464de2b41204796a17cc3a0f5bc5)]: Bump version to 0.13.3 (Benjamin Lee) [#528](https://github.com/UC-Davis-molecular-computing/scadnano/pull/528)
- [[6de75fd](https://github.com/UC-Davis-molecular-computing/scadnano/commit/6de75fdc78033ddaebc029150a43e7360fce839f)]: Fix typo in release title (Benjamin Lee) [#528](https://github.com/UC-Davis-molecular-computing/scadnano/pull/528)
- [[3c69ac6](https://github.com/UC-Davis-molecular-computing/scadnano/commit/3c69ac6ba8ee7d4aa6eb23482cfa7fcce7fdea34)]: added description of "assign DNA complement from bound strands" to README (David Doty) [#544](https://github.com/UC-Davis-molecular-computing/scadnano/pull/544)
- [[5969809](https://github.com/UC-Davis-molecular-computing/scadnano/commit/5969809152dbea07ed37b55472a957a8ba04b3f4)]: closes [#520](https://github.com/UC-Davis-molecular-computing/scadnano/issues/520); copy strands from a design, load a new design, and then paste the strands into the newly loaded design (David Doty) [#544](https://github.com/UC-Davis-molecular-computing/scadnano/pull/544)
- [[56b860d](https://github.com/UC-Davis-molecular-computing/scadnano/commit/56b860d56456d91455ed345cd001dceee3533f78)]: closes [#530](https://github.com/UC-Davis-molecular-computing/scadnano/issues/530): allow row-major and column/major order of export of strands (David Doty) [#532](https://github.com/UC-Davis-molecular-computing/scadnano/pull/532)
- [[f4c179a](https://github.com/UC-Davis-molecular-computing/scadnano/commit/f4c179adfd7f6c3b9ccb79bbcb7bf9daffc26fc5)]: Update README.md (David Doty) [#544](https://github.com/UC-Davis-molecular-computing/scadnano/pull/544)
- [[779e288](https://github.com/UC-Davis-molecular-computing/scadnano/commit/779e28802e8ea875dc2f9df6808a03afe85e04fd)]: Update README.md (David Doty) [#544](https://github.com/UC-Davis-molecular-computing/scadnano/pull/544)
- [[d3edf3d](https://github.com/UC-Davis-molecular-computing/scadnano/commit/d3edf3d628210b0df92cb4d2083232fdcb16098a)]: Fixes [#489](https://github.com/UC-Davis-molecular-computing/scadnano/issues/489), removes AppState equality checks in UT (Benjamin Lee) [#538](https://github.com/UC-Davis-molecular-computing/scadnano/pull/538)
- [[44ab413](https://github.com/UC-Davis-molecular-computing/scadnano/commit/44ab413f405f9a31418df5977a8c00950ee13efe)]: Remove extraneous checks from unit tests (Benjamin Lee) [#538](https://github.com/UC-Davis-molecular-computing/scadnano/pull/538)
- [[8b96d6c](https://github.com/UC-Davis-molecular-computing/scadnano/commit/8b96d6cba8b2316d60fdbe47edb36e792a2e4af1)]: Temporarily change backend due to maintenance (Benjamin Lee) [#539](https://github.com/UC-Davis-molecular-computing/scadnano/pull/539)
- [[fad560a](https://github.com/UC-Davis-molecular-computing/scadnano/commit/fad560aa24b6fe4ff29dc4b0049a76009c8c4f41)]: Changing backend URLs to https server (Cosmo) [#543](https://github.com/UC-Davis-molecular-computing/scadnano/pull/543)

[Changes][v0.13.3]


<a id="v0.13.2"></a>
## [v0.13.2](https://github.com/UC-Davis-molecular-computing/scadnano/releases/tag/v0.13.2) - 2020-11-22

# new feature: "assign DNA complement from bound strands"

I couldn't think of a less awkward phrase, but what this feature allows you to do (see here: [#518](https://github.com/UC-Davis-molecular-computing/scadnano/issues/518)) is to assign a DNA sequence to a strand based on existing strands bound to it that already have DNA assigned. This is under the context menu when right-clicking on a strand or a group of selected strands:

![image](https://user-images.githubusercontent.com/19274365/99916017-49e2b480-2cbc-11eb-9d58-de7400977b3f.png)

The "normal" way, particular for DNA origami with a single scaffold strand that is bound to every staple strand, is to assign a DNA sequnce to the scaffold and allow the complementary DNA sequence to be computed for every staple strand bound to it.

But in some circumstances, you might have some strand(s) that already have DNA sequences assigned, and through some modification of the design, new strand(s) come to be bound to them that were not present in the design at the time the DNA sequence was assigned. This feature allows you to select that new strand (or many strands if you like), and tell it to receive the appropriate complementary DNA sequence. It is equivalent to iterating over each strand bound to the selected strand(s), selecting "Assign DNA" from the context menu, and selecting the option "assign complement to bound strands", re-assigning the DNA sequence already assigned to that strand.

# bug fix: exporting modifications to IDT files

This is technically classified as a bug fix, but really it's a feature I simply forgot to implement until now. The scadnano web interface supports displaying modifications on the 5' and 3' ends, and internal modifications, together with a "IDT text" field indicating what to output in exported files for ordering DNA strands from the synthesis company IDT. But until this version, the IDT text field was omitted from the exported DNA sequences. For instance, if you add a 5' biotin modification using IDT code `/5Biosg/`:

![image](https://user-images.githubusercontent.com/19274365/99915945-df317900-2cbb-11eb-992f-c69383594595.png)

then it will show up in exported IDT files using the same text `/5Biosg/`.


## Commits
- [[76ba84c](https://github.com/UC-Davis-molecular-computing/scadnano/commit/76ba84c02f2c61c97a4fc162efc0d098ae7e2392)]: closes [#518](https://github.com/UC-Davis-molecular-computing/scadnano/issues/518): add "assign DNA complement from bound strands" option (David Doty) [#523](https://github.com/UC-Davis-molecular-computing/scadnano/pull/523)
- [[9b80745](https://github.com/UC-Davis-molecular-computing/scadnano/commit/9b8074556b9e450866750e4c8413cf6aeffaef3b)]: fixes [#524](https://github.com/UC-Davis-molecular-computing/scadnano/issues/524): DNA ends not selectable by scaffold/staple after changing strand type (David Doty) [#527](https://github.com/UC-Davis-molecular-computing/scadnano/pull/527)
- [[60ef6b8](https://github.com/UC-Davis-molecular-computing/scadnano/commit/60ef6b8daeb2392c1f2139300983c2a639666784)]: beefed up error-handling when catching errors with no cause or message field (David Doty) [#527](https://github.com/UC-Davis-molecular-computing/scadnano/pull/527)
- [[0fc270b](https://github.com/UC-Davis-molecular-computing/scadnano/commit/0fc270bb6e127a855c4eeb9c670351de0e07719d)]: fixes [#525](https://github.com/UC-Davis-molecular-computing/scadnano/issues/525): export sequences to IDT should put modifications in sequence (David Doty) [#527](https://github.com/UC-Davis-molecular-computing/scadnano/pull/527)
- [[92035e9](https://github.com/UC-Davis-molecular-computing/scadnano/commit/92035e956713b8c07b7df7d1e67950b1a593e463)]: fixed unit test to properly test is_scaffold property on domains after Strand is_scaffold property is set by calling initialize(), which sets Domain.is_scaffold field (David Doty) [#527](https://github.com/UC-Davis-molecular-computing/scadnano/pull/527)
- [[981081a](https://github.com/UC-Davis-molecular-computing/scadnano/commit/981081a3e9e49482ca2ed203c6ca5bf75cbe68fa)]: bumped version (David Doty) [#527](https://github.com/UC-Davis-molecular-computing/scadnano/pull/527)
- [[5bd9ba2](https://github.com/UC-Davis-molecular-computing/scadnano/commit/5bd9ba2cec89fd3ca5b4136db6ae426ea2e6ead8)]: Merge branch 'master' into dev (David Doty) [#527](https://github.com/UC-Davis-molecular-computing/scadnano/pull/527)

[Changes][v0.13.2]


<a id="v0.13.1"></a>
## [v0.13.1](https://github.com/UC-Davis-molecular-computing/scadnano/releases/tag/v0.13.1) - 2020-11-22

No changes to software itself so web application is identical to [v0.13.0](https://github.com/UC-Davis-molecular-computing/scadnano/releases/tag/v0.13.0).

Fixes Github Action for deploying website.

## Commits
- [[5d9a910](https://github.com/UC-Davis-molecular-computing/scadnano/commit/5d9a91048f54f441c612cf0840d667da3f6bfa36)]: Fixes [#522](https://github.com/UC-Davis-molecular-computing/scadnano/issues/522); Fix build error in gh-pages action (Benjamin Lee) [#526](https://github.com/UC-Davis-molecular-computing/scadnano/pull/526)
- [[630ec30](https://github.com/UC-Davis-molecular-computing/scadnano/commit/630ec301ea34642a8ff445913f3c8ea30f4f4790)]: Update version to v0.13.1 (Benjamin Lee) [#526](https://github.com/UC-Davis-molecular-computing/scadnano/pull/526)

[Changes][v0.13.1]


<a id="v0.13.0"></a>
## [v0.13.0](https://github.com/UC-Davis-molecular-computing/scadnano/releases/tag/v0.13.0) - 2020-11-21

## Improved Batch Editing

can select many objects and edit/delete them at once, when objects are:


* deletions/insertions: deleting in batch, editing insertion length in batch, and adding many deletions/insertions to many helices by pressing Ctrl when adding to one Helix. The last is especially useful for doing *twist-correction* (see https://doi.org/10.1038/nchem.1070, https://www.dna.caltech.edu/Papers/stacking-bonds2011.pdf, Fig. 1) on DNA origami, which involves adding a "column" of deletions to every helix at the same offset.

![scadnano-batch-deletion-actual](https://user-images.githubusercontent.com/31255679/99882309-4aa01b80-2bd4-11eb-917f-ec287d1e437c.gif)


* loopouts/crossovers (could delete before, now can convert between them, or change loopout lengths, in batch)
![scadnano-batch-crossover-loopout](https://user-images.githubusercontent.com/31255679/99882368-c0a48280-2bd4-11eb-8b24-a0aac729c31d.gif)


* modifications
![batch-modification](https://user-images.githubusercontent.com/31255679/99882497-bc2c9980-2bd5-11eb-8765-9c21209056db.gif)



* 5'/3' ends and add same modification to all of them at once
![scadnano-batch-modification-create](https://user-images.githubusercontent.com/31255679/99898852-bbd5e200-2c59-11eb-8103-cf4b0905af8a.gif)


## Rope Select Mode

![scadnano-rope-select](https://user-images.githubusercontent.com/31255679/99882588-6f958e00-2bd6-11eb-94d1-c2cba4876f52.gif)


Users can now draw an arbitrary non-self-intersecting polygon to select many items at once

## Right click to edit insertion length

![scadnano-modification-right-click](https://user-images.githubusercontent.com/31255679/99898958-85e52d80-2c5a-11eb-9942-8bf69ae9469d.gif)


Previously this would be done by using (s)elect mode and clicking on the insertion. Now, users must right click on the insertion.

## Links to older versions

![scadnano-older-versions](https://user-images.githubusercontent.com/31255679/99882622-c26f4580-2bd6-11eb-9f62-5968e8ae7150.png)


Starting with [v0.12.1](https://github.com/UC-Davis-molecular-computing/scadnano/releases/tag/v0.12.1), older versions of scadnano will  hosted at scadnano.org/{version number}. This might be useful in case an update breaks some functionality.

## Swap x and z coordinates

This change should not affect any users using only the web interface, but may be a breaking change for anyone using the Python scripting library. Python scripts using the "none" grid and specifying 3D coordinates will need to be rewritten so that x and z coordinates are swapped.

Previously, positive x moved right in the main view and into the screen in the side view, and positive z moved right in the side view and out of the screen in the main view. Now these are swapped.

If you are curious why this was done, read here: [#488](https://github.com/UC-Davis-molecular-computing/scadnano/issues/488)


## Commits
- [[a3c6b33](https://github.com/UC-Davis-molecular-computing/scadnano/commit/a3c6b332ddfa035525d774d513f708608f9f027f)]: added whitespace between IDT name displayed in footer and Strand name (David Doty) [#507](https://github.com/UC-Davis-molecular-computing/scadnano/pull/507)
- [[4f9121f](https://github.com/UC-Davis-molecular-computing/scadnano/commit/4f9121fb8e73f9d1b8828f5710ad6079b66821fc)]: Update dart.yml (Benjamin Lee) [#485](https://github.com/UC-Davis-molecular-computing/scadnano/pull/485)
- [[b7731f5](https://github.com/UC-Davis-molecular-computing/scadnano/commit/b7731f58902b3a548a63aca3593a489ea0812b0f)]: Update CONTRIBUTING.md (David Doty) [#507](https://github.com/UC-Davis-molecular-computing/scadnano/pull/507)
- [[6454166](https://github.com/UC-Davis-molecular-computing/scadnano/commit/6454166714685d50471c72a4c67d2be3500fc04a)]: Fixes [#473](https://github.com/UC-Davis-molecular-computing/scadnano/issues/473); side cursor title use yz instead of xy (Benjamin Lee) [#486](https://github.com/UC-Davis-molecular-computing/scadnano/pull/486)
- [[028162c](https://github.com/UC-Davis-molecular-computing/scadnano/commit/028162cea896651aff4e864539297a0d7a3f8be9)]: Fixes [#473](https://github.com/UC-Davis-molecular-computing/scadnano/issues/473); side cursor title use zy instead of xy (Benjamin Lee) [#486](https://github.com/UC-Davis-molecular-computing/scadnano/pull/486)
- [[d75a989](https://github.com/UC-Davis-molecular-computing/scadnano/commit/d75a98949427d194a8adb119f01cd0071a505f3c)]: Performance improvement for strand selection (Benjamin Lee) [#487](https://github.com/UC-Davis-molecular-computing/scadnano/pull/487)
- [[4c50667](https://github.com/UC-Davis-molecular-computing/scadnano/commit/4c5066732abae278e190ace9d1f54d5c37424ff7)]: fixed bug with setting HTML id of modification that disabled right-click context menu for some of them (David Doty) [#507](https://github.com/UC-Davis-molecular-computing/scadnano/pull/507)
- [[cc44388](https://github.com/UC-Davis-molecular-computing/scadnano/commit/cc44388aa38c90befdeebfb878d90ef655df98d7)]: fixed bug in converting from gridless 3D positions to square grid positions (David Doty) [#507](https://github.com/UC-Davis-molecular-computing/scadnano/pull/507)
- [[cc9e10b](https://github.com/UC-Davis-molecular-computing/scadnano/commit/cc9e10b4ea7f1db096238b48c92f5ebfd93f893b)]: added unit test for util.position3d_to_grid_position (David Doty) [#507](https://github.com/UC-Davis-molecular-computing/scadnano/pull/507)
- [[36d27dd](https://github.com/UC-Davis-molecular-computing/scadnano/commit/36d27dd00b048fb63105951b4afad5c4a4e491a1)]: when adding modification, dialog remembers choice of modification display text, id, and idt text (depending on type of mod: 5', 3', or internal), so that it does not need to be typed in the next dialog. (useful for adding several copies of the same modification to several places in the design) (David Doty) [#507](https://github.com/UC-Davis-molecular-computing/scadnano/pull/507)
- [[cf4ab54](https://github.com/UC-Davis-molecular-computing/scadnano/commit/cf4ab54871b0be8bf5c3cede32da0d3304d13ec2)]: removed string id as option to set when adding or editing modification; now it automatically uses the IDT text field as the ID. (David Doty) [#507](https://github.com/UC-Davis-molecular-computing/scadnano/pull/507)
- [[9d681a1](https://github.com/UC-Davis-molecular-computing/scadnano/commit/9d681a1a8d5096cb1b83f47b25d1e61a4c5423ec)]: added ability to convert all selected crossovers to loopouts via right-click context menu (haven't yet implemented changing all loopout lengths at once, including setting length to 0 to convert back to crossover) (David Doty) [#507](https://github.com/UC-Davis-molecular-computing/scadnano/pull/507)
- [[c5625b2](https://github.com/UC-Davis-molecular-computing/scadnano/commit/c5625b294b579ff4a63d9ffe9c9bea2541b15103)]: Fixes [#488](https://github.com/UC-Davis-molecular-computing/scadnano/issues/488); swap position x z coordinate (Benjamin Lee) [#499](https://github.com/UC-Davis-molecular-computing/scadnano/pull/499)
- [[8e5bf03](https://github.com/UC-Davis-molecular-computing/scadnano/commit/8e5bf03d977df2724865157a38593b5ad7ac1999)]: fixed bug allowing null ModificationInternal.allowed_bases in constructor (David Doty) [#507](https://github.com/UC-Davis-molecular-computing/scadnano/pull/507)
- [[421b66f](https://github.com/UC-Davis-molecular-computing/scadnano/commit/421b66f50ee1c9ec96bdafd5264996cebbc5f30e)]: closes [#493](https://github.com/UC-Davis-molecular-computing/scadnano/issues/493) ; displays more nicely loopouts on a single helix between two domains in the same direction, so it looks more like an insertion (David Doty) [#507](https://github.com/UC-Davis-molecular-computing/scadnano/pull/507)
- [[0191ce1](https://github.com/UC-Davis-molecular-computing/scadnano/commit/0191ce142a8b5197f629c6000e7b2d6b490a6844)]: can select many loopouts and change all of their lengths at once (or convert all to crossovers by setting length 0) (David Doty) [#507](https://github.com/UC-Davis-molecular-computing/scadnano/pull/507)
- [[2eb1bc4](https://github.com/UC-Davis-molecular-computing/scadnano/commit/2eb1bc4ffc3b67d8014971d791bb9bef062c3d96)]: updated pubspec.yamp to fix analyzer error after upgrading to Dart  2.10 (David Doty) [#507](https://github.com/UC-Davis-molecular-computing/scadnano/pull/507)
- [[8b9a2b7](https://github.com/UC-Davis-molecular-computing/scadnano/commit/8b9a2b71e4c6cf9c3982c4a38100c1b671005b4a)]: fixed bug where helix groups were not properly updated after changing a helix's index (David Doty) [#507](https://github.com/UC-Davis-molecular-computing/scadnano/pull/507)
- [[5aff64c](https://github.com/UC-Davis-molecular-computing/scadnano/commit/5aff64c9e7b833869f2a1c2f6a70f4da56b8f3a4)]: Update helices_reducer.dart (David Doty) [#507](https://github.com/UC-Davis-molecular-computing/scadnano/pull/507)
- [[6201886](https://github.com/UC-Davis-molecular-computing/scadnano/commit/620188600c1f385428b2a2a7a7b3c75454c011fc)]: Update pubspec.yaml (David Doty) [#507](https://github.com/UC-Davis-molecular-computing/scadnano/pull/507)
- [[4879318](https://github.com/UC-Davis-molecular-computing/scadnano/commit/487931868d8a35818bdd1ece390660d0b3678c8a)]: Update pubspec.yaml (David Doty) [#507](https://github.com/UC-Davis-molecular-computing/scadnano/pull/507)
- [[ed98954](https://github.com/UC-Davis-molecular-computing/scadnano/commit/ed989541811eabd68b42e118c91bdea7eb1677c0)]: changed IDT export plates code to put last 24 strands on last 96-well plate if necessary (since minimum per plate is 24), and similarly for 96 strands per 384-well plate. (David Doty) [#507](https://github.com/UC-Davis-molecular-computing/scadnano/pull/507)
- [[758ec7d](https://github.com/UC-Davis-molecular-computing/scadnano/commit/758ec7d4edef15677c5ab39ae48831334e98f630)]: fixed bug where deletions/insertions not updated properly when reflecting strands horizontally. (David Doty) [#507](https://github.com/UC-Davis-molecular-computing/scadnano/pull/507)
- [[b68b9f4](https://github.com/UC-Davis-molecular-computing/scadnano/commit/b68b9f4677c6e82a22aae7524ebcea2fdc1e28ad)]: closes [#494](https://github.com/UC-Davis-molecular-computing/scadnano/issues/494); allow deletions/insertions to be added to all domains in a HelixGroup occupying the clicked offset, which helps with implementing twist correcting-deletions for flat square-lattice origami, for instance (David Doty) [#507](https://github.com/UC-Davis-molecular-computing/scadnano/pull/507)
- [[2a6e225](https://github.com/UC-Davis-molecular-computing/scadnano/commit/2a6e225c565881483f0651fa457f3fdde6a0c900)]: fixed unit tests to account for new "all_helices" field in DeletionAdd and InsertionAdd (David Doty) [#507](https://github.com/UC-Davis-molecular-computing/scadnano/pull/507)
- [[8112c43](https://github.com/UC-Davis-molecular-computing/scadnano/commit/8112c43d33e1197e0695ec2b32df41390cbba9e5)]: closes [#501](https://github.com/UC-Davis-molecular-computing/scadnano/issues/501); make deletions/insertions selectable/deletable; this makes it easier to select large groups of deletions or insertions and delete them, instead of clicking one at a time (David Doty) [#507](https://github.com/UC-Davis-molecular-computing/scadnano/pull/507)
- [[70e6468](https://github.com/UC-Davis-molecular-computing/scadnano/commit/70e6468469096f947af95fa692563af88101aa8f)]: fixed bug when removing only deletions or only insertions (David Doty) [#507](https://github.com/UC-Davis-molecular-computing/scadnano/pull/507)
- [[1bfb660](https://github.com/UC-Davis-molecular-computing/scadnano/commit/1bfb6601aec9d61f244c72b91955e3e4e29d5c87)]: closes [#504](https://github.com/UC-Davis-molecular-computing/scadnano/issues/504); add right-click context menu to insertion to allow editing insertion length; When multiple insertions are selected, this adjusts all of their lengths. (David Doty) [#507](https://github.com/UC-Davis-molecular-computing/scadnano/pull/507)
- [[113355f](https://github.com/UC-Davis-molecular-computing/scadnano/commit/113355fa9b0fc366f6ce3492a421ee5d34f0f48d)]: added discussion of new select/remove capability for insertions/deletions (David Doty) [#507](https://github.com/UC-Davis-molecular-computing/scadnano/pull/507)
- [[bc5bc99](https://github.com/UC-Davis-molecular-computing/scadnano/commit/bc5bc99fa6752313ae58da33cc9ea0acc9471625)]: Fix helix position set on crossover for [#488](https://github.com/UC-Davis-molecular-computing/scadnano/issues/488) (Benjamin Lee) [#499](https://github.com/UC-Davis-molecular-computing/scadnano/pull/499)
- [[2066621](https://github.com/UC-Davis-molecular-computing/scadnano/commit/2066621e05d5b2169d7b3ec82e468f2a3d6e4a35)]: Merge branch 'dev' into dev-issue-488 (Benjamin Lee) [#499](https://github.com/UC-Davis-molecular-computing/scadnano/pull/499)
- [[e3050a5](https://github.com/UC-Davis-molecular-computing/scadnano/commit/e3050a5f42975d244d8008edd56f15f0638cc1a3)]: closes [#505](https://github.com/UC-Davis-molecular-computing/scadnano/issues/505); can select many modifications and edit/delete them in batch. Deleting can either be done by pressing the delete key, or by right-clicking and selecting "Remove modification" (both will delete everything that is selected, which is only modifications, since nothing else is selectable when modifications are selectable) (David Doty) [#507](https://github.com/UC-Davis-molecular-computing/scadnano/pull/507)
- [[73cc42d](https://github.com/UC-Davis-molecular-computing/scadnano/commit/73cc42dd67566f8791bb9d812455c2e56934a4ea)]: closes [#502](https://github.com/UC-Davis-molecular-computing/scadnano/issues/502); can select many 3' ends or 5' ends and add same modification to all of them (David Doty) [#507](https://github.com/UC-Davis-molecular-computing/scadnano/pull/507)
- [[8c9a614](https://github.com/UC-Davis-molecular-computing/scadnano/commit/8c9a614f6e249e5507c75d174332339690e53a26)]: Fixes [#500](https://github.com/UC-Davis-molecular-computing/scadnano/issues/500); freeze versions in all GitHub actions (Benjamin Lee) [#506](https://github.com/UC-Davis-molecular-computing/scadnano/pull/506)
- [[e30040a](https://github.com/UC-Davis-molecular-computing/scadnano/commit/e30040a7eb9ba01e28304eca0d6aede426730d9c)]: Merge branch 'dev' into dev-issue-488 (Benjamin Lee) [#499](https://github.com/UC-Davis-molecular-computing/scadnano/pull/499)
- [[da634a0](https://github.com/UC-Davis-molecular-computing/scadnano/commit/da634a00c5c57588317ec5b28840a6a012620ae9)]: Revert pubspec version to 2.9 for [#500](https://github.com/UC-Davis-molecular-computing/scadnano/issues/500) (Benjamin Lee) [#506](https://github.com/UC-Davis-molecular-computing/scadnano/pull/506)
- [[3802a5d](https://github.com/UC-Davis-molecular-computing/scadnano/commit/3802a5dcd9c3ec2aa64bfaabc27833611915219e)]: Update web examples (Benjamin Lee) [#499](https://github.com/UC-Davis-molecular-computing/scadnano/pull/499)
- [[d8af1fc](https://github.com/UC-Davis-molecular-computing/scadnano/commit/d8af1fc80340f8ed3704dffa2e3c02169382430d)]: Fix analyzer issue (Benjamin Lee) [#506](https://github.com/UC-Davis-molecular-computing/scadnano/pull/506)
- [[8bc218e](https://github.com/UC-Davis-molecular-computing/scadnano/commit/8bc218e2a996a19dba65d25a0ed2c33ce99569f3)]: Set build_runner to ^1.10.1 (Benjamin Lee) [#506](https://github.com/UC-Davis-molecular-computing/scadnano/pull/506)
- [[1e77fe2](https://github.com/UC-Davis-molecular-computing/scadnano/commit/1e77fe2996d846c2159ec551657e97c7c232e697)]: updated README with instructions on batch editing/adding/deleting modifications/insertions/deletions as in issues [#502](https://github.com/UC-Davis-molecular-computing/scadnano/issues/502), [#502](https://github.com/UC-Davis-molecular-computing/scadnano/issues/502), [#504](https://github.com/UC-Davis-molecular-computing/scadnano/issues/504), [#505](https://github.com/UC-Davis-molecular-computing/scadnano/issues/505) (David Doty) [#507](https://github.com/UC-Davis-molecular-computing/scadnano/pull/507)
- [[8039cc0](https://github.com/UC-Davis-molecular-computing/scadnano/commit/8039cc03e0d9e5f9c464ae9b3a6f0dee09814031)]: Fixes [#490](https://github.com/UC-Davis-molecular-computing/scadnano/issues/490); store old versions of scadnano at version-specific URLs (Benjamin Lee) [#508](https://github.com/UC-Davis-molecular-computing/scadnano/pull/508)
- [[6a12f7d](https://github.com/UC-Davis-molecular-computing/scadnano/commit/6a12f7d78513ae5b638abf326f8be16cf76c8b19)]: Update README.md (David Doty) [#507](https://github.com/UC-Davis-molecular-computing/scadnano/pull/507)
- [[6aa32c9](https://github.com/UC-Davis-molecular-computing/scadnano/commit/6aa32c9b9dcd0b183cafd35308539ecd30060491)]: added note to README explaining how to simulate loopouts on end of a strand using 5'/3' modifications (David Doty) [#507](https://github.com/UC-Davis-molecular-computing/scadnano/pull/507)
- [[4f69b72](https://github.com/UC-Davis-molecular-computing/scadnano/commit/4f69b725af1e3c353e70f8359ada8f5cbb75ad38)]: Add links to older version (Benjamin Lee) [#510](https://github.com/UC-Davis-molecular-computing/scadnano/pull/510)
- [[7b959f4](https://github.com/UC-Davis-molecular-computing/scadnano/commit/7b959f41fa9b6cdcf1b5c3dc34d72a21fa366a30)]: closes [#364](https://github.com/UC-Davis-molecular-computing/scadnano/issues/364); add "rope select" mode to select items by drawing an arbitrary polygon (David Doty) [#511](https://github.com/UC-Davis-molecular-computing/scadnano/pull/511)
- [[0834bcd](https://github.com/UC-Davis-molecular-computing/scadnano/commit/0834bcd18cfd0ed726be7804eb52c1fd1c3658ad)]: Update README.md (David Doty) [#507](https://github.com/UC-Davis-molecular-computing/scadnano/pull/507)
- [[15cfaf3](https://github.com/UC-Davis-molecular-computing/scadnano/commit/15cfaf3476e051c55551d7605ecf27fa2fa97c7f)]: Ctrl+A now selects all selectable items while in rope select mode (David Doty) [#507](https://github.com/UC-Davis-molecular-computing/scadnano/pull/507)
- [[3c13379](https://github.com/UC-Davis-molecular-computing/scadnano/commit/3c1337938d6c52eac934dec1f98e23a0496600be)]: closes [#513](https://github.com/UC-Davis-molecular-computing/scadnano/issues/513); unselect selected objects when switching from non-end select mode to "all ends" select mode (David Doty) [#507](https://github.com/UC-Davis-molecular-computing/scadnano/pull/507)
- [[fa2c3d8](https://github.com/UC-Davis-molecular-computing/scadnano/commit/fa2c3d8de86d4b9776cde5d51fb0c2fee3acfab3)]: Update README.md (David Doty) [#507](https://github.com/UC-Davis-molecular-computing/scadnano/pull/507)
- [[d19ac32](https://github.com/UC-Davis-molecular-computing/scadnano/commit/d19ac32b88656de64e26a42c8e96e27cd0ef15ee)]: Add dropdown right component for making sub menus (Benjamin Lee) [#510](https://github.com/UC-Davis-molecular-computing/scadnano/pull/510)
- [[6c13377](https://github.com/UC-Davis-molecular-computing/scadnano/commit/6c133774a142052c36dbf71fe536c010bbb39ab5)]: removed statement from README recommending single-stranded Domains for extensions on the end of a strand, since 5'/3' modifications are now the recommended way to do that (David Doty) [#507](https://github.com/UC-Davis-molecular-computing/scadnano/pull/507)
- [[2879ffc](https://github.com/UC-Davis-molecular-computing/scadnano/commit/2879ffc1fba4602c4a031df93da650ce46405507)]: Update README.md (David Doty) [#507](https://github.com/UC-Davis-molecular-computing/scadnano/pull/507)
- [[22b1065](https://github.com/UC-Davis-molecular-computing/scadnano/commit/22b1065e4ec35032bec13acfdf0e3db699d110c6)]: Update README.md (David Doty) [#507](https://github.com/UC-Davis-molecular-computing/scadnano/pull/507)
- [[ee8301e](https://github.com/UC-Davis-molecular-computing/scadnano/commit/ee8301e7a3e893d1d9e0ab8ee588e2cd0b543372)]: Update README.md (David Doty) [#507](https://github.com/UC-Davis-molecular-computing/scadnano/pull/507)
- [[889bdc8](https://github.com/UC-Davis-molecular-computing/scadnano/commit/889bdc8f8029e0330a42b9697acadd4a99b4595c)]: rearranged other versions in dropdown menu (David Doty) [#507](https://github.com/UC-Davis-molecular-computing/scadnano/pull/507)
- [[7880ad8](https://github.com/UC-Davis-molecular-computing/scadnano/commit/7880ad8a5a3e542757147a8c933633b271ffddbe)]: Merge branch 'master' into dev (David Doty) [#507](https://github.com/UC-Davis-molecular-computing/scadnano/pull/507)
- [[4ae14c6](https://github.com/UC-Davis-molecular-computing/scadnano/commit/4ae14c6e70e38eef3c16cd910f9981dd82346608)]: re-arranged list of versions in constants.dart to make an explicit list of older versions and add CURRENT_VERSION to it (more DRY not to write the same current version twice) (David Doty) [#507](https://github.com/UC-Davis-molecular-computing/scadnano/pull/507)
- [[319524c](https://github.com/UC-Davis-molecular-computing/scadnano/commit/319524c11d4871cc38e9be8f75936bb8bc56ed08)]: fixed bug where rope selections were made even if rope polygon did not have >= 3 points ; now it must have >= 3 points for anything to get selected (David Doty) [#507](https://github.com/UC-Davis-molecular-computing/scadnano/pull/507)
- [[dc4ada7](https://github.com/UC-Davis-molecular-computing/scadnano/commit/dc4ada73a1ac1a8dc82d18ac55900684858b5852)]: fixes [#509](https://github.com/UC-Davis-molecular-computing/scadnano/issues/509); display hairpins properly when 5' end is on reverse domain (David Doty) [#507](https://github.com/UC-Davis-molecular-computing/scadnano/pull/507)
- [[c207995](https://github.com/UC-Davis-molecular-computing/scadnano/commit/c207995e9980abefed75c13be39a2f0bf8aa194b)]: fixed bug in menu not having unique React key for link to dev site (David Doty) [#507](https://github.com/UC-Davis-molecular-computing/scadnano/pull/507)
- [[3b55689](https://github.com/UC-Davis-molecular-computing/scadnano/commit/3b55689d7d485303d919c2146e7fca408b38c68e)]: fixed bug in loading null design (David Doty) [#507](https://github.com/UC-Davis-molecular-computing/scadnano/pull/507)
- [[c1180d1](https://github.com/UC-Davis-molecular-computing/scadnano/commit/c1180d15253d96471d3919de613933c809ba41aa)]: modified export to use Strand.idt.name or Strand.name if they exist, before going with default (David Doty) [#507](https://github.com/UC-Davis-molecular-computing/scadnano/pull/507)
- [[59a2638](https://github.com/UC-Davis-molecular-computing/scadnano/commit/59a2638f492c34efce2ad8c4712b96a9c6b3d4ed)]: fixes [#519](https://github.com/UC-Davis-molecular-computing/scadnano/issues/519); don't use IDT text as key for modifications if two types of modifications have the same IDT text (David Doty) [#507](https://github.com/UC-Davis-molecular-computing/scadnano/pull/507)
- [[8484ca0](https://github.com/UC-Davis-molecular-computing/scadnano/commit/8484ca07626a6cd592f5c5998318df0a801b0834)]: added v0.12.2 to list of older versions to link to in Help menu (David Doty) [#507](https://github.com/UC-Davis-molecular-computing/scadnano/pull/507)
- [[62fb2c7](https://github.com/UC-Davis-molecular-computing/scadnano/commit/62fb2c78537cf711c6763359c8c9df8b25c4a2ed)]: added note in menu on link to current version (e..g, https://scadnano.org/v0.13.0) that it is the current version (David Doty) [#507](https://github.com/UC-Davis-molecular-computing/scadnano/pull/507)

[Changes][v0.13.0]


<a id="v0.12.2"></a>
## [v0.12.2](https://github.com/UC-Davis-molecular-computing/scadnano/releases/tag/v0.12.2) - 2020-11-18

## Commits
- [[256ccfb](https://github.com/UC-Davis-molecular-computing/scadnano/commit/256ccfb4ae64f46ed07dbc9a0dac8d9083f68a7d)]: Fixes [#512](https://github.com/UC-Davis-molecular-computing/scadnano/issues/512); fix strand color picker (Benjamin Lee) [#516](https://github.com/UC-Davis-molecular-computing/scadnano/pull/516)
- [[470dfac](https://github.com/UC-Davis-molecular-computing/scadnano/commit/470dfacca889f812f2d565a260f227ec6dd8c54a)]: Rename event to _ (Benjamin Lee) [#516](https://github.com/UC-Davis-molecular-computing/scadnano/pull/516)

[Changes][v0.12.2]


<a id="v0.12.1"></a>
## [v0.12.1](https://github.com/UC-Davis-molecular-computing/scadnano/releases/tag/v0.12.1) - 2020-09-29

# Better color picker

Before, one had to type a hex string such as `#ff0000` to assign a color to a Strand. Now a more advanced tool is available:

![image](https://user-images.githubusercontent.com/19274365/94577181-1a1eaf80-022b-11eb-9029-fef5178f0010.png)


# Strand, Domain, and Loopout names
Strands, domains, and loopouts now have a `name` field. Unfortunately they cannot yet be set in the web interface. They can be set in the Python scripting library: 

- https://scadnano-python-package.readthedocs.io/en/latest/#scadnano.Domain.name
- https://scadnano-python-package.readthedocs.io/en/latest/#scadnano.Domain.set_name
- https://scadnano-python-package.readthedocs.io/en/latest/#scadnano.Loopout.name
- https://scadnano-python-package.readthedocs.io/en/latest/#scadnano.Loopout.set_name
- https://scadnano-python-package.readthedocs.io/en/latest/#scadnano.Strand.name
- https://scadnano-python-package.readthedocs.io/en/latest/#scadnano.Strand.set_name

The Strand name is displayed in the tooltip on hover:

![image](https://user-images.githubusercontent.com/19274365/94576278-03c42400-022a-11eb-81f4-001edd2b692c.png)

and in the footer when in "backbone" mode:

![image](https://user-images.githubusercontent.com/19274365/94576371-1cccd500-022a-11eb-8f93-93fec5e40830.png)

The domain and loopout names can be displayed through the option "Show domain names" in the View menu:

![image](https://user-images.githubusercontent.com/19274365/94577346-4fc39880-022b-11eb-9f33-046f42b691d3.png)

The convention is that two domain names are "complementary" if they are the same name, except that exactly one ends with a `*`. 

The option "Show domain name mismatches" will show a red star warning to indicate if two domains both have names assigned, but

- the names are not complementary:

  ![image](https://user-images.githubusercontent.com/19274365/94576793-995fb380-022a-11eb-915b-78f6b427c2e0.png)

- or the domains do not have the same start and end offsets:

  ![image](https://user-images.githubusercontent.com/19274365/94576957-cf9d3300-022a-11eb-9529-3613f0d02130.png)


## Commits
- [[eeb8ddc](https://github.com/UC-Davis-molecular-computing/scadnano/commit/eeb8ddca9738c71712fcbbaa1c5a93bcf3d8e96b)]: updated paper URL (David Doty) [#483](https://github.com/UC-Davis-molecular-computing/scadnano/pull/483)
- [[16d5d66](https://github.com/UC-Davis-molecular-computing/scadnano/commit/16d5d66462de604a353adbfd6eb16e692dff8a9f)]: fixed loopout name centering (David Doty) [#483](https://github.com/UC-Davis-molecular-computing/scadnano/pull/483)
- [[ec085fd](https://github.com/UC-Davis-molecular-computing/scadnano/commit/ec085fd4dcb5b1c968495deb1658a1d01b9bee48)]: footer displays strand name (in addition to IDT strand name) in backbone mode (David Doty) [#483](https://github.com/UC-Davis-molecular-computing/scadnano/pull/483)
- [[27a7f1d](https://github.com/UC-Davis-molecular-computing/scadnano/commit/27a7f1d8f5fe083a524d066a9bee4f7ca0ff7fa8)]: fixed typos in CONTRIBUTING and README (David Doty) [#483](https://github.com/UC-Davis-molecular-computing/scadnano/pull/483)
- [[9a4d6c8](https://github.com/UC-Davis-molecular-computing/scadnano/commit/9a4d6c8f5633b723eb148be9511b476bec48040d)]: added check for null design when setting displayed group name in side view (David Doty) [#483](https://github.com/UC-Davis-molecular-computing/scadnano/pull/483)
- [[4b75cee](https://github.com/UC-Davis-molecular-computing/scadnano/commit/4b75cee34f75d1ce85f4208a3bdce4c1280db63d)]: fixed [#472](https://github.com/UC-Davis-molecular-computing/scadnano/issues/472); When reading from a scadnano JSON file, duplicate deletions/insertions are removed. (David Doty) [#483](https://github.com/UC-Davis-molecular-computing/scadnano/pull/483)
- [[3f8f841](https://github.com/UC-Davis-molecular-computing/scadnano/commit/3f8f841e157c3201cab1f7a8405ddb785df5b111)]: added check for multiple inconsistent insertions, and unit tests for duplicate deletions/insertions, related to issue [#472](https://github.com/UC-Davis-molecular-computing/scadnano/issues/472) (David Doty) [#483](https://github.com/UC-Davis-molecular-computing/scadnano/pull/483)
- [[4f12a66](https://github.com/UC-Davis-molecular-computing/scadnano/commit/4f12a667af4db935e09eeae14e5fb9067ffbc032)]: added some error-checking code to deletions/insertions JSON parsing (David Doty) [#483](https://github.com/UC-Davis-molecular-computing/scadnano/pull/483)
- [[2dfc052](https://github.com/UC-Davis-molecular-computing/scadnano/commit/2dfc0525fca9021134955747df1c2afd5d2f4356)]: add option to show domain name mismatches; closes [#471](https://github.com/UC-Davis-molecular-computing/scadnano/issues/471) (rishabhmudradi) [#475](https://github.com/UC-Davis-molecular-computing/scadnano/pull/475)
- [[6bbea7b](https://github.com/UC-Davis-molecular-computing/scadnano/commit/6bbea7b948a2bfc633d232fed714f003e3b2c4a5)]: Update CONTRIBUTING.md (David Doty) [#483](https://github.com/UC-Davis-molecular-computing/scadnano/pull/483)
- [[5f8c80c](https://github.com/UC-Davis-molecular-computing/scadnano/commit/5f8c80cc3c4173ee3f18c3ebdf5e5bffc06690ff)]: fixing error in spelling (rishabhmudradi) [#475](https://github.com/UC-Davis-molecular-computing/scadnano/pull/475)
- [[3896c0a](https://github.com/UC-Davis-molecular-computing/scadnano/commit/3896c0ab74f562f30f856afea69053cd991f3c86)]: fixed bug causing crash when displaying domain name mismatches and some domain does not have a name (David Doty) [#483](https://github.com/UC-Davis-molecular-computing/scadnano/pull/483)
- [[1800a95](https://github.com/UC-Davis-molecular-computing/scadnano/commit/1800a954e772c6190aab411cc98c5fb9b037abde)]: Fixes [#199](https://github.com/UC-Davis-molecular-computing/scadnano/issues/199); add strand color picker (Benjamin Lee) [#479](https://github.com/UC-Davis-molecular-computing/scadnano/pull/479)
- [[945c904](https://github.com/UC-Davis-molecular-computing/scadnano/commit/945c904a8cb7d00ccb8c90947f8de88bbd4b0164)]: Fixes [#280](https://github.com/UC-Davis-molecular-computing/scadnano/issues/280); Enable helix selection clear on load (Benjamin Lee) [#481](https://github.com/UC-Davis-molecular-computing/scadnano/pull/481)
- [[ce49bb6](https://github.com/UC-Davis-molecular-computing/scadnano/commit/ce49bb61db664863bfb528558211a0933375f1c4)]: fixed bug in adding modification through web interface; was improperly checking whether a DialogCheck was enabled, but that index was a DialogRadio; now supports disabling certain dialog items when a DialogRadio option(s) is selected (David Doty) [#483](https://github.com/UC-Davis-molecular-computing/scadnano/pull/483)
- [[6879b82](https://github.com/UC-Davis-molecular-computing/scadnano/commit/6879b82dcb7ab3aefc6242d4718d031005f72b55)]: fixed bug in displaying domain name mismatches (David Doty) [#483](https://github.com/UC-Davis-molecular-computing/scadnano/pull/483)
- [[31061b0](https://github.com/UC-Davis-molecular-computing/scadnano/commit/31061b0c379dba1b6c9ba88c774c2e8a30fe1620)]: fixed [#482](https://github.com/UC-Davis-molecular-computing/scadnano/issues/482) (in last commit but forgot to add to commit message) (David Doty) [#483](https://github.com/UC-Davis-molecular-computing/scadnano/pull/483)
- [[eb2d670](https://github.com/UC-Davis-molecular-computing/scadnano/commit/eb2d6701db2c7e40123845dde807bddc45a730c2)]: bumped version (David Doty) [#483](https://github.com/UC-Davis-molecular-computing/scadnano/pull/483)

[Changes][v0.12.1]


<a id="v0.12.0"></a>
## [v0.12.0](https://github.com/UC-Davis-molecular-computing/scadnano/releases/tag/v0.12.0) - 2020-09-01

Optional field `name` now supported in Strand, Domain, and Loopout.

The name is displayed (optionally) in the scadnano web interface.

All three are also used with the dsd DNA sequence designer (not public yet).

Many other minor features and bugfixes; see below.

## Commits
- [[771f5b0](https://github.com/UC-Davis-molecular-computing/scadnano/commit/771f5b0df2eecefee866eba52fad2a02ecd1ba08)]: Fix [#453](https://github.com/UC-Davis-molecular-computing/scadnano/issues/453); Fix svg-png-caching image translation (Benjamin Lee) [#454](https://github.com/UC-Davis-molecular-computing/scadnano/pull/454)
- [[0165e55](https://github.com/UC-Davis-molecular-computing/scadnano/commit/0165e552eb4589fd8f52c7f9a37c1c5860c81327)]: changed poorly named "context_menu_strand" to "context_menu_crossover" (David Doty) [#470](https://github.com/UC-Davis-molecular-computing/scadnano/pull/470)
- [[dfefc6e](https://github.com/UC-Davis-molecular-computing/scadnano/commit/dfefc6ee00b3d1c657b9472a8e743f4472c02781)]: adding editing/removing/adding modifications to designs; closes#208 (rishabhmudradi) [#457](https://github.com/UC-Davis-molecular-computing/scadnano/pull/457)
- [[c60a34e](https://github.com/UC-Davis-molecular-computing/scadnano/commit/c60a34e18f770f07b14f3c99050445983051597d)]: Updating selected index for adding modifications; closes [#208](https://github.com/UC-Davis-molecular-computing/scadnano/issues/208) (rishabhmudradi) [#457](https://github.com/UC-Davis-molecular-computing/scadnano/pull/457)
- [[6a0bb13](https://github.com/UC-Davis-molecular-computing/scadnano/commit/6a0bb13b808619d258780d1d87200bbdbafcf309)]: Disabling index_of_dna_base_idx when necessary (rishabhmudradi) [#457](https://github.com/UC-Davis-molecular-computing/scadnano/pull/457)
- [[040dffa](https://github.com/UC-Davis-molecular-computing/scadnano/commit/040dffaec2e9450f6cf536ec629d7c612bc5ae15)]: Editing view options (rishabhmudradi) [#457](https://github.com/UC-Davis-molecular-computing/scadnano/pull/457)
- [[67c3715](https://github.com/UC-Davis-molecular-computing/scadnano/commit/67c37156f86e2af99e3c735e6918f484a5c295cd)]: fixes [#407](https://github.com/UC-Davis-molecular-computing/scadnano/issues/407); when re-assigning helix idx, re-assign view order (David Doty) [#470](https://github.com/UC-Davis-molecular-computing/scadnano/pull/470)
- [[b4377f7](https://github.com/UC-Davis-molecular-computing/scadnano/commit/b4377f7ad1814e53f6c7d8433ff4e32f811ded1b)]: fixes [#460](https://github.com/UC-Davis-molecular-computing/scadnano/issues/460): Dialog form input elements should be enabled when conditions are met [#460](https://github.com/UC-Davis-molecular-computing/scadnano/issues/460) (David Doty) [#470](https://github.com/UC-Davis-molecular-computing/scadnano/pull/470)
- [[e23fe02](https://github.com/UC-Davis-molecular-computing/scadnano/commit/e23fe0201604e0981b6b610ba3562a7c313e258c)]: Update design_dialog_form.dart (David Doty) [#470](https://github.com/UC-Davis-molecular-computing/scadnano/pull/470)
- [[b6c8b20](https://github.com/UC-Davis-molecular-computing/scadnano/commit/b6c8b208ec8623fdbc3c2c45ffa5ab46130d785d)]: only selects DNA ends on left-click; closes [#458](https://github.com/UC-Davis-molecular-computing/scadnano/issues/458) (rishabhmudradi) [#463](https://github.com/UC-Davis-molecular-computing/scadnano/pull/463)
- [[c4fdfbe](https://github.com/UC-Davis-molecular-computing/scadnano/commit/c4fdfbeefbc0d69e0efde1b14a48bd1782aabac4)]: using constants and adding Middle_Click (rishabhmudradi) [#463](https://github.com/UC-Davis-molecular-computing/scadnano/pull/463)
- [[a917fe2](https://github.com/UC-Davis-molecular-computing/scadnano/commit/a917fe2a50a7061a231f7ed85395dcb442688c24)]: closes [#464](https://github.com/UC-Davis-molecular-computing/scadnano/issues/464); display domain/loopout labels (David Doty) [#470](https://github.com/UC-Davis-molecular-computing/scadnano/pull/470)
- [[beb22aa](https://github.com/UC-Davis-molecular-computing/scadnano/commit/beb22aabcab88999316d47109cec833b4757eee1)]: Adding code for pointer_up (rishabhmudradi) [#466](https://github.com/UC-Davis-molecular-computing/scadnano/pull/466)
- [[56a936a](https://github.com/UC-Davis-molecular-computing/scadnano/commit/56a936a988b5198b5670905518f9e03d7e745055)]: Adding comments for event.button on a mac (rishabhmudradi) [#466](https://github.com/UC-Davis-molecular-computing/scadnano/pull/466)
- [[b26c339](https://github.com/UC-Davis-molecular-computing/scadnano/commit/b26c3399db76cb51554c6f2efae2a7ababa3f8ed)]: Adding comment (rishabhmudradi) [#466](https://github.com/UC-Davis-molecular-computing/scadnano/pull/466)
- [[cbed2e4](https://github.com/UC-Davis-molecular-computing/scadnano/commit/cbed2e44c036ca249fd56aba5fe18581da14ffb0)]: minor (David Doty) [#470](https://github.com/UC-Davis-molecular-computing/scadnano/pull/470)
- [[d52e414](https://github.com/UC-Davis-molecular-computing/scadnano/commit/d52e414c0382361dbdf03c6a0ce8acedf9abf836)]: uncapitalized menu items (David Doty) [#470](https://github.com/UC-Davis-molecular-computing/scadnano/pull/470)
- [[31a079c](https://github.com/UC-Davis-molecular-computing/scadnano/commit/31a079cc3fdc7be3b1eaaa87339db87f3e96c8ec)]: changed paper links in README to doi links (hopefully more permanent) (David Doty) [#470](https://github.com/UC-Davis-molecular-computing/scadnano/pull/470)
- [[dbd3476](https://github.com/UC-Davis-molecular-computing/scadnano/commit/dbd34762c57626e3834c2ce282936ae594ad9033)]: added instructions for voting on issues in GitHub (David Doty) [#470](https://github.com/UC-Davis-molecular-computing/scadnano/pull/470)
- [[7d19d63](https://github.com/UC-Davis-molecular-computing/scadnano/commit/7d19d63d9ccafa06fd358c6a48cc218176e0dfc9)]: added optional String name fields to Strand, Domain, and Loopout; these are used now instead of (the untyped) label to assign names to Strands, Domains, and Loopouts in the dsd DNA strand designer (though Strand labels are still used to assign Strand groups in the dsd sequence designer); also domain name is displayed (optionally) in the web interface now instead of label (David Doty) [#470](https://github.com/UC-Davis-molecular-computing/scadnano/pull/470)

[Changes][v0.12.0]


<a id="v0.11.3"></a>
## [v0.11.3](https://github.com/UC-Davis-molecular-computing/scadnano/releases/tag/v0.11.3) - 2020-08-13

Minor feature enhancements.

## Commits
- [[31f49eb](https://github.com/UC-Davis-molecular-computing/scadnano/commit/31f49eb7864f92d5c372ebebdefceba2003732d3)]: closes [#442](https://github.com/UC-Davis-molecular-computing/scadnano/issues/442); add option to right-click on helix away from circle in main view (e.g., on gray lines, or the white space in between them) to bring up the context menu; WARNING: currently only works when not in backbone mode (David Doty) [#452](https://github.com/UC-Davis-molecular-computing/scadnano/pull/452)
- [[a52093a](https://github.com/UC-Davis-molecular-computing/scadnano/commit/a52093ab66eef5225ff3adb0beedee34708106d0)]: updated README to point at simpler URL in Python library README (David Doty) [#452](https://github.com/UC-Davis-molecular-computing/scadnano/pull/452)
- [[821ccff](https://github.com/UC-Davis-molecular-computing/scadnano/commit/821ccfffe3a750322d2983cef10b76b00ade618c)]: fixed context menu for right-clicking on helix lines/white offset squares, even when in backbone mode (David Doty) [#452](https://github.com/UC-Davis-molecular-computing/scadnano/pull/452)
- [[8fe1506](https://github.com/UC-Davis-molecular-computing/scadnano/commit/8fe15060f4d5c719bc6bcb73964f8be2e5c422a6)]: Create 2_helix_origami.sc (David Doty) [#452](https://github.com/UC-Davis-molecular-computing/scadnano/pull/452)
- [[30f4f38](https://github.com/UC-Davis-molecular-computing/scadnano/commit/30f4f38c8d30b1d69d5c00a20e64da4541b6f37b)]: add view option to show length of loopout next to loopout; closes [#426](https://github.com/UC-Davis-molecular-computing/scadnano/issues/426) (rishabhmudradi) [#443](https://github.com/UC-Davis-molecular-computing/scadnano/pull/443)
- [[6e50857](https://github.com/UC-Davis-molecular-computing/scadnano/commit/6e50857f9416a7bbf5ebe60843467f923c33cf22)]: updated examples (David Doty) [#452](https://github.com/UC-Davis-molecular-computing/scadnano/pull/452)
- [[3f9e221](https://github.com/UC-Davis-molecular-computing/scadnano/commit/3f9e2213417beca04686afcd2da20e0eb24a628a)]: fixes [#414](https://github.com/UC-Davis-molecular-computing/scadnano/issues/414); make copy/paste "anchor" be top left even when y-axis is inverted (David Doty) [#452](https://github.com/UC-Davis-molecular-computing/scadnano/pull/452)
- [[4d2142b](https://github.com/UC-Davis-molecular-computing/scadnano/commit/4d2142b5c8a3c9312b6f1d67c973c5b6534613fe)]: changed footer display from "substrand length" to "domain length" (David Doty) [#452](https://github.com/UC-Davis-molecular-computing/scadnano/pull/452)
- [[96698c0](https://github.com/UC-Davis-molecular-computing/scadnano/commit/96698c06aa2d237af9539b0656bd7bbfc6666792)]: Update 2_helix_origami.sc (David Doty) [#452](https://github.com/UC-Davis-molecular-computing/scadnano/pull/452)
- [[e403526](https://github.com/UC-Davis-molecular-computing/scadnano/commit/e40352607900614ca4c2e0ca9375561abc26a2ef)]: Disable redux dev tools for release (Benjamin Lee) [#444](https://github.com/UC-Davis-molecular-computing/scadnano/pull/444)
- [[6092209](https://github.com/UC-Davis-molecular-computing/scadnano/commit/60922095e01d0527adc87ee2518d4ca9571338ca)]: Updating required issues (rishabhmudradi) [#443](https://github.com/UC-Davis-molecular-computing/scadnano/pull/443)
- [[31777c1](https://github.com/UC-Davis-molecular-computing/scadnano/commit/31777c14490656bcacc2853cee6f782cf32d3688)]: Adding new design_main_loopout_length class (rishabhmudradi) [#443](https://github.com/UC-Davis-molecular-computing/scadnano/pull/443)
- [[ddbdab1](https://github.com/UC-Davis-molecular-computing/scadnano/commit/ddbdab1b8356bd9179d209169233d1c7332b44f8)]: Adding css_selector called loopout_length (rishabhmudradi) [#443](https://github.com/UC-Davis-molecular-computing/scadnano/pull/443)
- [[1bef1e2](https://github.com/UC-Davis-molecular-computing/scadnano/commit/1bef1e2e3b9192fafd7b81f26854a77ebc4ea770)]: Merge branch 'dev' into add-view-option-to-show-length-of-loopout-next-to-loopout (David Doty) [#443](https://github.com/UC-Davis-molecular-computing/scadnano/pull/443)
- [[f0ae4bc](https://github.com/UC-Davis-molecular-computing/scadnano/commit/f0ae4bcdb57082c43299ce9d1665d35b37e3fae1)]: Merge branch 'dev' into add-view-option-to-show-length-of-loopout-next-to-loopout (rishabhmudradi) [#443](https://github.com/UC-Davis-molecular-computing/scadnano/pull/443)
- [[e77e54d](https://github.com/UC-Davis-molecular-computing/scadnano/commit/e77e54d820f5b24e12df65c21e95ce0d724eb0e9)]: Removing loopout parameter (rishabhmudradi) [#443](https://github.com/UC-Davis-molecular-computing/scadnano/pull/443)
- [[e29933a](https://github.com/UC-Davis-molecular-computing/scadnano/commit/e29933a2e61d0f14726dda08f6bf62f39ff439c1)]: Update README.md (David Doty) [#452](https://github.com/UC-Davis-molecular-computing/scadnano/pull/452)
- [[d8d004c](https://github.com/UC-Davis-molecular-computing/scadnano/commit/d8d004c76151c1a895dd2f2d2f7f14bd1afc621f)]: removed redundant imports (David Doty) [#452](https://github.com/UC-Davis-molecular-computing/scadnano/pull/452)
- [[a4146b7](https://github.com/UC-Davis-molecular-computing/scadnano/commit/a4146b73ce03d7902efe658a62113d161474f0ce)]: Fixes [#436](https://github.com/UC-Davis-molecular-computing/scadnano/issues/436); properly display cached PNG of DNA sequences, when some helix group is translated to negative y position; Fixes [#438](https://github.com/UC-Davis-molecular-computing/scadnano/issues/438); exported SVG main set bounding box just large enough to contain elements (Benjamin Lee) [#448](https://github.com/UC-Davis-molecular-computing/scadnano/pull/448)
- [[79c2d35](https://github.com/UC-Davis-molecular-computing/scadnano/commit/79c2d35d09043f2c33d26484a71e78079d4939e2)]: Update CONTRIBUTING.md (David Doty) [#452](https://github.com/UC-Davis-molecular-computing/scadnano/pull/452)
- [[78eaff8](https://github.com/UC-Davis-molecular-computing/scadnano/commit/78eaff85a81335ed742407900aab74458d5f69ff)]: added two examples (David Doty) [#452](https://github.com/UC-Davis-molecular-computing/scadnano/pull/452)
- [[466202a](https://github.com/UC-Davis-molecular-computing/scadnano/commit/466202aa2b17cd2a4611daca1e52e5d11b0cc8fd)]: changed default inter-helix gap to be 1 nm (previously was 0.5 nm) (David Doty) [#452](https://github.com/UC-Davis-molecular-computing/scadnano/pull/452)
- [[83f35f9](https://github.com/UC-Davis-molecular-computing/scadnano/commit/83f35f9df53e466941975a5093a8c0b765f720ac)]: updated Design constructor to allow geometry to be specified; fixed unit tests to be less brittle about geometry parameters (David Doty) [#452](https://github.com/UC-Davis-molecular-computing/scadnano/pull/452)
- [[16e3d60](https://github.com/UC-Davis-molecular-computing/scadnano/commit/16e3d60bb28781685ac2204b345e3a148ca84623)]: disabled Google analytics on localhost (David Doty) [#452](https://github.com/UC-Davis-molecular-computing/scadnano/pull/452)
- [[e4b4db4](https://github.com/UC-Davis-molecular-computing/scadnano/commit/e4b4db42024fc5d232421a683d3872153e00b4e5)]: bumped version (David Doty) [#452](https://github.com/UC-Davis-molecular-computing/scadnano/pull/452)

[Changes][v0.11.3]


<a id="v0.11.2"></a>
## [v0.11.2](https://github.com/UC-Davis-molecular-computing/scadnano/releases/tag/v0.11.2) - 2020-08-07

Minor bug-fix release.

The Help menu now shows the current version and links to the associated release notes page. (Will be a broken link for the scadnano.org/dev site in general since releases only show up on the master branch.)

## Commits
- [[90321cc](https://github.com/UC-Davis-molecular-computing/scadnano/commit/90321ccb4d915cb4291a22820cbdccde36b20d37)]: added instructions to README for selecting/deleting helices (David Doty) [#441](https://github.com/UC-Davis-molecular-computing/scadnano/pull/441)
- [[e941f5b](https://github.com/UC-Davis-molecular-computing/scadnano/commit/e941f5b7bd14c770f8a7ed058675d16eaefd5527)]: fixed bug in loading old versions of AppUIStateStorables from localStorage that prevented menu from rendering (David Doty) [#441](https://github.com/UC-Davis-molecular-computing/scadnano/pull/441)
- [[2bf5bfa](https://github.com/UC-Davis-molecular-computing/scadnano/commit/2bf5bfaf143b34add5d3bd4dec22a3f396e494ce)]: fixed bug with displaying and storing invert_yz correctly (David Doty) [#441](https://github.com/UC-Davis-molecular-computing/scadnano/pull/441)
- [[d59f1d0](https://github.com/UC-Davis-molecular-computing/scadnano/commit/d59f1d030707e53db33c879957959569fe164a98)]: added help menu item showing currently version number and linking to release notes (David Doty) [#441](https://github.com/UC-Davis-molecular-computing/scadnano/pull/441)

[Changes][v0.11.2]


<a id="v0.11.0"></a>
## [v0.11.0](https://github.com/UC-Davis-molecular-computing/scadnano/releases/tag/v0.11.0) - 2020-08-06

Helix groups to help display rotated and translated sets of helices
==

This release adds a major feature: helix groups with their own position and orientation.

Many origami designs have helices that are not all parallel, but in the great majority of those, there are a few *groups* of helices, where within a group, the helices are all parallel. scadnano now supports displaying these groups separately in the cross-section side view, and displaying them at different positions and rotations in the main view.

Although scadnano will never be ideal for visualizing 3D designs, this feature should help to directly visualize most 2D designs (where all DNA helices lie in a plane).

Briefly, the three angles to describe the orientation of any object in 3D space are pitch, roll, and yaw. In each helix, the roll is its forward domain backbone angle at offset 0, which is displayed in the side view when the [slice bar](https://github.com/UC-Davis-molecular-computing/scadnano/releases/tag/v0.15.0) is enabled. **Update:** helices have their pitch and yaw fields removed. See https://github.com/UC-Davis-molecular-computing/scadnano-python-package/releases/tag/v0.16.0, https://github.com/UC-Davis-molecular-computing/scadnano/releases/tag/v0.16.0, [#597](https://github.com/UC-Davis-molecular-computing/scadnano/issues/597). Now these are only settable through helix groups. 

Yaw corresponds to rotating "out of the screen" in the main view, and it is ignored by the scadnano web interface (though remains a field that is stored for compatibility with 3D modeling tools).

Pitch corresponds to rotating in the plane of the main view. Helices can now be placed into different groups, and each group has its own pitch, roll, yaw, and 3D (x,y,z) position. The default is that all helices are in the same group, called "default_group", with all these values set to 0.

You can create new groups, and each helix will be translated by the *z*- and *y*- coordinates of the group's position (the main view is the *z*-*y* plane), and in the main view, each helix will be rotated clockwise by the pitch angle of the group (specified in degrees). For example, the following design (inspired by https://www.nature.com/articles/nnano.2016.256) has four groups, at pitch angles 0, 90, 180, and 270:

![image](https://user-images.githubusercontent.com/19274365/89589803-44d82300-d7fb-11ea-8f1d-c7323b3f569e.png)

The "west" group, with pitch 0, is shown in the side view.

Each group also has its own grid (e.g., if you want you can use the square grid on one group, the honeycomb grid on another, and no grid on a third) and helices_view_order.

Selected strands cannot be copied or moved if they occupy more than one group. (Note that even a single strand can occupy many groups, e.g., the scaffold above.) However, a selected set of strands can be copied/moved from one group to another.

See the [README](https://github.com/UC-Davis-molecular-computing/scadnano/tree/latest#readme) for documentation. Helix groups are also supported in the [Python scripting package](https://github.com/UC-Davis-molecular-computing/scadnano-python-package#readme)

Move group edit mode
==
One can set the position, as well as any other property, of a helix group through the new side view menu. However, one can also set the position using the new "move group" edit mode. In this mode, one can still pan the main view by clicking and dragging the background. 

However, if you press the Shift or Ctrl key (Cmd on Mac), then clicking and dragging will move the helix group currently displayed in the side view, i.e., it will change its *z* and *y* coordinates. The *x* coordinate of the helix group, like the *yaw* angle, is there for compatibility with 3D modeling tools, but is ignored by the scadnano web interface, although the *x* coordinate of a *helix* using the *none* grid is displayed in the side view.

[**Note:** At the time of this release, the *x* and *z* coordinates were swapped so that *x* was horizontal in the main view, but they have been changed since then and now *z* is horizontal in the main view (and *x* horizontal in the side view): [#488](https://github.com/UC-Davis-molecular-computing/scadnano/issues/488)]

Note that there's currently no way to use the pointer to change the pitch angle; these are set by manually typing an angle in the `pitch` field after selected Group&rarr;adjust current group.

Moving groups of domains
==
Domains are now selectable and movable. They can also be deleted by selecting and pressing delete (deleting a 5' or 3' deletes the domain as well). The same rules as strands apply: a set of domains can only be moved if they all are in the same helix group, but they can be moved to another helix group.


## Commits
- [[442b5a5](https://github.com/UC-Davis-molecular-computing/scadnano/commit/442b5a57d395342acd642326ebd2fc3e13739589)]: added note to README about security restrictions preventing saving the file (David Doty) [#439](https://github.com/UC-Davis-molecular-computing/scadnano/pull/439)
- [[c01e89a](https://github.com/UC-Davis-molecular-computing/scadnano/commit/c01e89aa889a7ee6638e8630a5e028e4cafd8d8e)]: fixed README link to issue for saving problems in Chrome (David Doty) [#439](https://github.com/UC-Davis-molecular-computing/scadnano/pull/439)
- [[1b9e834](https://github.com/UC-Davis-molecular-computing/scadnano/commit/1b9e834119eedc5dc4d126dd2f231ef5fca05194)]: fixed README link to issue, again (David Doty) [#439](https://github.com/UC-Davis-molecular-computing/scadnano/pull/439)
- [[86415d2](https://github.com/UC-Davis-molecular-computing/scadnano/commit/86415d26a4f4f3ed64fc88f9f96e2bfdccfdfe38)]: Update README.md (David Doty) [#439](https://github.com/UC-Davis-molecular-computing/scadnano/pull/439)
- [[f3f031e](https://github.com/UC-Davis-molecular-computing/scadnano/commit/f3f031e2890e066d2dc7f67c4fe6a6c5cec9ebef)]: unselect strands when switching out of select mode; closes [#389](https://github.com/UC-Davis-molecular-computing/scadnano/issues/389) (rishabhmudradi) [#406](https://github.com/UC-Davis-molecular-computing/scadnano/pull/406)
- [[9f70130](https://github.com/UC-Davis-molecular-computing/scadnano/commit/9f70130605c239454f2d336245d61b10403b8965)]: Updating onClick code to be inline (rishabhmudradi) [#406](https://github.com/UC-Davis-molecular-computing/scadnano/pull/406)
- [[d3df5a4](https://github.com/UC-Davis-molecular-computing/scadnano/commit/d3df5a4899e3346cd5dedf1bbcdad6529c07e68e)]: added link to dev version in help menu (David Doty) [#439](https://github.com/UC-Davis-molecular-computing/scadnano/pull/439)
- [[38d51b0](https://github.com/UC-Davis-molecular-computing/scadnano/commit/38d51b01ad2e72c9c7277750f4d0ebd0cbc09216)]: fixed reducer_test call to old function name app_state_from_dna_design (David Doty) [#439](https://github.com/UC-Davis-molecular-computing/scadnano/pull/439)
- [[2eab946](https://github.com/UC-Davis-molecular-computing/scadnano/commit/2eab9468ae81890bd7df9b3101b39aaa4dd445ee)]: addresses issue [#36](https://github.com/UC-Davis-molecular-computing/scadnano/issues/36) but does not fix it totally; helix idxs can now be changed one at a time, and not with a recalculation of view order until [#407](https://github.com/UC-Davis-molecular-computing/scadnano/issues/407) is addressed (David Doty) [#439](https://github.com/UC-Davis-molecular-computing/scadnano/pull/439)
- [[23468d5](https://github.com/UC-Davis-molecular-computing/scadnano/commit/23468d5cc5569e604b9673ccb4a04515537b962d)]: added geometry as prop to many view components so crossovers are drawn correctly based on main SVG distance between helices (David Doty) [#439](https://github.com/UC-Davis-molecular-computing/scadnano/pull/439)
- [[d5f22a7](https://github.com/UC-Davis-molecular-computing/scadnano/commit/d5f22a72d4c8c0baab034c730ae8128026eed1fb)]: cleaned up imports (David Doty) [#439](https://github.com/UC-Davis-molecular-computing/scadnano/pull/439)
- [[234961d](https://github.com/UC-Davis-molecular-computing/scadnano/commit/234961daffb4150c57bbe7e298fa444a223bb322)]: updated README to promote "easy to read file format" as a major feature, and added link to section with example (David Doty) [#439](https://github.com/UC-Davis-molecular-computing/scadnano/pull/439)
- [[e29da26](https://github.com/UC-Davis-molecular-computing/scadnano/commit/e29da26d6a5cc8a6b9e88d041da5518c5c779636)]: noted that screenshot is annotated (David Doty) [#439](https://github.com/UC-Davis-molecular-computing/scadnano/pull/439)
- [[84e37dd](https://github.com/UC-Davis-molecular-computing/scadnano/commit/84e37dd3488dae9a838da4971b316d8bce8cac6d)]: removed debugging print statement (David Doty) [#439](https://github.com/UC-Davis-molecular-computing/scadnano/pull/439)
- [[f6a58cc](https://github.com/UC-Davis-molecular-computing/scadnano/commit/f6a58ccabe53257741f1492a6966d75d422b6ef7)]: added unit tests for Helix groups and added group type to state/group.dart and groups field to Design (David Doty) [#418](https://github.com/UC-Davis-molecular-computing/scadnano/pull/418)
- [[2a40c8b](https://github.com/UC-Davis-molecular-computing/scadnano/commit/2a40c8b8eb72b2bd3c7d5d2a80ce9fac6e678b73)]: enabled visual display of helix groups with positions and pitch specified, and ability to move/copy strands and move DNA ends within and between the groups (David Doty) [#418](https://github.com/UC-Davis-molecular-computing/scadnano/pull/418)
- [[239ba41](https://github.com/UC-Davis-molecular-computing/scadnano/commit/239ba410de3da5b40bb6d1939f7aea8d3690e83e)]: updated helix position set based on crossover to disable only if all group grids are not None, and to show a pop-up warning on any group with a non-none grid (David Doty) [#418](https://github.com/UC-Davis-molecular-computing/scadnano/pull/418)
- [[4af349e](https://github.com/UC-Davis-molecular-computing/scadnano/commit/4af349e6f8ee50d606642e8f57915365dd7469fa)]: fixed bugs with updating helices_view_order within a group after helix is added or removed (David Doty) [#418](https://github.com/UC-Davis-molecular-computing/scadnano/pull/418)
- [[3414d94](https://github.com/UC-Davis-molecular-computing/scadnano/commit/3414d9407174fa1b1d7f5c744d5ef2f6bbbb9f10)]: fixed bugs in storing and restoring localStorage; changed so that we automatically detect on each Action whether Design or AppUIStateStorables changed instead of requiring explicit subtyping of correct Action type (David Doty) [#418](https://github.com/UC-Davis-molecular-computing/scadnano/pull/418)
- [[a334411](https://github.com/UC-Davis-molecular-computing/scadnano/commit/a334411823c652419bc1ccb9cf99ec8cfdd39f7e)]: fixed calculation of selection box intersection with selectable elements to work with translated and rotated helix groups (David Doty) [#418](https://github.com/UC-Davis-molecular-computing/scadnano/pull/418)
- [[ff3a279](https://github.com/UC-Davis-molecular-computing/scadnano/commit/ff3a2793019e0b847fb97bebefe111c6bb08bdd5)]: fixed depicting of strand being creating when drawing a strand with pencil mode to properly transform for helix group (David Doty) [#418](https://github.com/UC-Davis-molecular-computing/scadnano/pull/418)
- [[75cab27](https://github.com/UC-Davis-molecular-computing/scadnano/commit/75cab27dc182a532da7255fe2470f3325d509d6d)]: fixed bug where exception was thrown when moving strand(s) from one helix group to another (David Doty) [#418](https://github.com/UC-Davis-molecular-computing/scadnano/pull/418)
- [[2a406b6](https://github.com/UC-Davis-molecular-computing/scadnano/commit/2a406b6ad2b47c875b3b8115538c85d22a6f37e7)]: fixed drawing of movign strand so loopouts look like loopouts and not like crossovers (David Doty) [#418](https://github.com/UC-Davis-molecular-computing/scadnano/pull/418)
- [[e46f294](https://github.com/UC-Davis-molecular-computing/scadnano/commit/e46f294413b9b19dca9de1dee5db147faec8860f)]: selected helices are stored in localStorage so that a design can be refreshed without losing this information (David Doty) [#418](https://github.com/UC-Davis-molecular-computing/scadnano/pull/418)
- [[2aa4033](https://github.com/UC-Davis-molecular-computing/scadnano/commit/2aa4033f8bc64d3afbfef89143c7999d2c8a8222)]: ensured that non-visible helices (unselected when only_display_selected_helices is true) are not used to calculate closest helix address when moving strands (David Doty) [#418](https://github.com/UC-Davis-molecular-computing/scadnano/pull/418)
- [[4a2b6b2](https://github.com/UC-Davis-molecular-computing/scadnano/commit/4a2b6b2f45a6a449894c6aa2b4b5a1c75c2e49bf)]: fixed some unit tests related to helices groups and JSON parsing (David Doty) [#418](https://github.com/UC-Davis-molecular-computing/scadnano/pull/418)
- [[88d63f4](https://github.com/UC-Davis-molecular-computing/scadnano/commit/88d63f4a21ccab7679df5c7d23f5c48f39d87074)]: fixes [#416](https://github.com/UC-Davis-molecular-computing/scadnano/issues/416); make bound Domains selectable and moveable (David Doty) [#418](https://github.com/UC-Davis-molecular-computing/scadnano/pull/418)
- [[9a8a2f0](https://github.com/UC-Davis-molecular-computing/scadnano/commit/9a8a2f056bb22917fcb92fd0cb394ed004b8ca74)]: fixed run-time type error with creating lists using List.of instead of List.from (David Doty) [#439](https://github.com/UC-Davis-molecular-computing/scadnano/pull/439)
- [[75a3886](https://github.com/UC-Davis-molecular-computing/scadnano/commit/75a388636b06834e3312c173b70f36461cc8d49f)]: updated README to document new features (David Doty) [#439](https://github.com/UC-Davis-molecular-computing/scadnano/pull/439)
- [[7383529](https://github.com/UC-Davis-molecular-computing/scadnano/commit/7383529b9af56b0a4c9dbc0b54fbe8eea0756810)]: fixes [#421](https://github.com/UC-Davis-molecular-computing/scadnano/issues/421); allow to delete a group with helices in it (David Doty) [#439](https://github.com/UC-Davis-molecular-computing/scadnano/pull/439)
- [[cbd8d6b](https://github.com/UC-Davis-molecular-computing/scadnano/commit/cbd8d6bb453736057881fee582b7314d94d04228)]: fixeds [#423](https://github.com/UC-Davis-molecular-computing/scadnano/issues/423); fix crash when changing between grids in a helix group (David Doty) [#439](https://github.com/UC-Davis-molecular-computing/scadnano/pull/439)
- [[fb243fc](https://github.com/UC-Davis-molecular-computing/scadnano/commit/fb243fcf970d4d8d9a26b99df672e8bb43ccc675)]: Adding StrandMaker class and tests. (rishabhmudradi) [#424](https://github.com/UC-Davis-molecular-computing/scadnano/pull/424)
- [[df20f99](https://github.com/UC-Davis-molecular-computing/scadnano/commit/df20f9974ff487f79068c495fc7ab30cde33e91b)]: fixed check for helices_view_order in "adjust helix group" interactive dialog (David Doty) [#439](https://github.com/UC-Davis-molecular-computing/scadnano/pull/439)
- [[d46e533](https://github.com/UC-Davis-molecular-computing/scadnano/commit/d46e5333bfb69d03042c843f9c3e095a610bf2d3)]: removed ability to change grid in "adjust group" dialog; made textfield for helices_view_order wide enough to fit existing helix index (David Doty) [#439](https://github.com/UC-Davis-molecular-computing/scadnano/pull/439)
- [[0744aae](https://github.com/UC-Davis-molecular-computing/scadnano/commit/0744aae9bdae79a7490aef38e242a174e7ec5b73)]: added ability to set helix min and max offsets based on exist domains; separate min and max offset settings for context menu options for helix to (David Doty) [#439](https://github.com/UC-Davis-molecular-computing/scadnano/pull/439)
- [[9ad2815](https://github.com/UC-Davis-molecular-computing/scadnano/commit/9ad2815e921a19d0aba44a697b0bad9967b78c37)]: Adding helices to the Design constructor (rishabhmudradi) [#424](https://github.com/UC-Davis-molecular-computing/scadnano/pull/424)
- [[10fc885](https://github.com/UC-Davis-molecular-computing/scadnano/commit/10fc885e1a4f5be506600658430c7516841ee2f5)]: fixes [#429](https://github.com/UC-Davis-molecular-computing/scadnano/issues/429); deletions and insertions not being translated and rotated correctly in helix groups (David Doty) [#439](https://github.com/UC-Davis-molecular-computing/scadnano/pull/439)
- [[ea12916](https://github.com/UC-Davis-molecular-computing/scadnano/commit/ea129166fd66d6438b48d8320a8e51af383d3f19)]: Changing Design constructor to accept an Iterable of helices (rishabhmudradi) [#424](https://github.com/UC-Davis-molecular-computing/scadnano/pull/424)
- [[6f1c767](https://github.com/UC-Davis-molecular-computing/scadnano/commit/6f1c7678e9312ec66e455a62b512c146df3ff81f)]: fixes [#323](https://github.com/UC-Davis-molecular-computing/scadnano/issues/323): add menu items to edit Geometry (David Doty) [#439](https://github.com/UC-Davis-molecular-computing/scadnano/pull/439)
- [[3f6cf2e](https://github.com/UC-Davis-molecular-computing/scadnano/commit/3f6cf2ee477650400c88fbfade47ddfa56642181)]: added README documentation for editing geometric parameters in menu (David Doty) [#439](https://github.com/UC-Davis-molecular-computing/scadnano/pull/439)
- [[1b8a511](https://github.com/UC-Davis-molecular-computing/scadnano/commit/1b8a511eeeb848cd63875a8d994344b0193da575)]: fixed unit tests that assumed geometry.inter_helix_gap=0.5 and bug where helix default_position was ignoring geometry inter_helix_gap parameter (David Doty) [#439](https://github.com/UC-Davis-molecular-computing/scadnano/pull/439)
- [[a69d19d](https://github.com/UC-Davis-molecular-computing/scadnano/commit/a69d19db168cfafda21e3f1a97c84fb95a954908)]: Changing Iterable helices to a List (rishabhmudradi) [#424](https://github.com/UC-Davis-molecular-computing/scadnano/pull/424)
- [[49cadb0](https://github.com/UC-Davis-molecular-computing/scadnano/commit/49cadb076e02a2cbdb3d90b266a85d0bfa1046e7)]: fixed bug where mouseover information in backbone mode was not being properly displayed when helix groups are translated and rotated (David Doty) [#439](https://github.com/UC-Davis-molecular-computing/scadnano/pull/439)
- [[471adac](https://github.com/UC-Davis-molecular-computing/scadnano/commit/471adac79e4f87d55b50683509ee73e8ca7712fe)]: fixes [#409](https://github.com/UC-Davis-molecular-computing/scadnano/issues/409); fix bug where crossover backbone information is shown for incorrect helix when hiding helices (David Doty) [#439](https://github.com/UC-Davis-molecular-computing/scadnano/pull/439)
- [[d38441a](https://github.com/UC-Davis-molecular-computing/scadnano/commit/d38441a14f9308e55152dadd20304a2a1251de7d)]: only rendering potential vertical crossovers between displayed helices (in case some are hidden) (David Doty) [#439](https://github.com/UC-Davis-molecular-computing/scadnano/pull/439)
- [[64f42f7](https://github.com/UC-Davis-molecular-computing/scadnano/commit/64f42f7cc8f7305241bb50b8c98b9931ce5f8ab9)]: closes [#400](https://github.com/UC-Davis-molecular-computing/scadnano/issues/400); (actually closed several commits ago but I forgot to mention it) (David Doty) [#439](https://github.com/UC-Davis-molecular-computing/scadnano/pull/439)
- [[d47564b](https://github.com/UC-Davis-molecular-computing/scadnano/commit/d47564b3d43cdcb56641e49e1d3fc7ebe26744ab)]: fixes [#431](https://github.com/UC-Davis-molecular-computing/scadnano/issues/431); fix bug where, if some helices are selected with "show only selected helices" display option on, and scadnano is restarted, helices are drawn in incorrect positions in main view when scadnano first starts (David Doty) [#439](https://github.com/UC-Davis-molecular-computing/scadnano/pull/439)
- [[5f49e6d](https://github.com/UC-Davis-molecular-computing/scadnano/commit/5f49e6dccba80ae246273c89cd7697c281a7d938)]: fixes [#430](https://github.com/UC-Davis-molecular-computing/scadnano/issues/430); fix side view helix display positions, and make them depend properly on geometry parameters; This commit also removes constants.BASE_WIDTH_SVG and constants.BASE_HEIGHT_SVG, and replaces them with appropriate references to a Geometry object for customizing in different designs. But font sizes are still "hard-coded" for the current default values, so it doesn't look good right now to set them much differently from the defaults. (David Doty) [#439](https://github.com/UC-Davis-molecular-computing/scadnano/pull/439)
- [[1ea8aa2](https://github.com/UC-Davis-molecular-computing/scadnano/commit/1ea8aa2bdbd76f38931d6986b12cd72963194800)]: fixed unit tests that were referencing removed constants (David Doty) [#439](https://github.com/UC-Davis-molecular-computing/scadnano/pull/439)
- [[a3a24a3](https://github.com/UC-Davis-molecular-computing/scadnano/commit/a3a24a3eb7be4dba8775588f23a7d1a5365de72e)]: increased font size of helix index in side view (David Doty) [#439](https://github.com/UC-Davis-molecular-computing/scadnano/pull/439)
- [[a4f30f4](https://github.com/UC-Davis-molecular-computing/scadnano/commit/a4f30f43d063dcd3d096acdccbe1d7e1e0947d35)]: updated origami cross tile example (David Doty) [#439](https://github.com/UC-Davis-molecular-computing/scadnano/pull/439)
- [[5402461](https://github.com/UC-Davis-molecular-computing/scadnano/commit/5402461927d3288d79c42c8910cba91097d7dbc5)]: added actions and reducers (but not yet edit mode) for ability to click and drag helix groups to change position (David Doty) [#435](https://github.com/UC-Davis-molecular-computing/scadnano/pull/435)
- [[1b4cc32](https://github.com/UC-Davis-molecular-computing/scadnano/commit/1b4cc32edc58e0d32355af81f542fc8f5f1ea76e)]: fixed bug where backbone mode information was not being displayed on mouse hover over helix (David Doty) [#434](https://github.com/UC-Davis-molecular-computing/scadnano/pull/434)
- [[75e4256](https://github.com/UC-Davis-molecular-computing/scadnano/commit/75e4256374fd6a77875992b5a962529140319269)]: fixed bug with setting helix rolls based on crossovers; added some unit tests for these actions (David Doty) [#434](https://github.com/UC-Davis-molecular-computing/scadnano/pull/434)
- [[23e293d](https://github.com/UC-Davis-molecular-computing/scadnano/commit/23e293dfdc96320b16f636370cffb5dd046239ed)]: closes [#422](https://github.com/UC-Davis-molecular-computing/scadnano/issues/422); allow helix group position to be changed "visually" by clicking and dragging (David Doty) [#435](https://github.com/UC-Davis-molecular-computing/scadnano/pull/435)
- [[e4c7da0](https://github.com/UC-Davis-molecular-computing/scadnano/commit/e4c7da0feca1116a7980cd36c1a68be85c18b38c)]: fixed bug in displaying DNA sequences when some helix groups are rotated and/or translated (David Doty) [#439](https://github.com/UC-Davis-molecular-computing/scadnano/pull/439)
- [[8a355c7](https://github.com/UC-Davis-molecular-computing/scadnano/commit/8a355c7503991156b6db7f2442a71efa55969b09)]: fixed bug in displaying DNA base mismatches in helix groups that were translated or rotated (David Doty) [#439](https://github.com/UC-Davis-molecular-computing/scadnano/pull/439)
- [[0f6dbfe](https://github.com/UC-Davis-molecular-computing/scadnano/commit/0f6dbfeffc47cccb6700c5cde24cf31d0f07390b)]: fixed error when exporting SVG (David Doty) [#439](https://github.com/UC-Davis-molecular-computing/scadnano/pull/439)
- [[cc2377b](https://github.com/UC-Davis-molecular-computing/scadnano/commit/cc2377b3085b4b4b722d800d4edfed86617db1fc)]: items such as strands no longer show shadow filter effect on mouseover unless Select mode is on (David Doty) [#439](https://github.com/UC-Davis-molecular-computing/scadnano/pull/439)
- [[f60fcc0](https://github.com/UC-Davis-molecular-computing/scadnano/commit/f60fcc0ea033f9bff167b7238e3d642c17641bd2)]: fixed visual display of strands moving while being dragged (David Doty) [#439](https://github.com/UC-Davis-molecular-computing/scadnano/pull/439)
- [[7b0173c](https://github.com/UC-Davis-molecular-computing/scadnano/commit/7b0173ce8687f6ecf27f677369b95ca4c24067b7)]: removed print statements (David Doty) [#439](https://github.com/UC-Davis-molecular-computing/scadnano/pull/439)
- [[2ce6885](https://github.com/UC-Davis-molecular-computing/scadnano/commit/2ce6885e94da9fad5331efd40b2cab276f0d56a0)]: turned off React DevTools (David Doty) [#439](https://github.com/UC-Davis-molecular-computing/scadnano/pull/439)

[Changes][v0.11.0]


<a id="v0.10.2"></a>
## [v0.10.2](https://github.com/UC-Davis-molecular-computing/scadnano/releases/tag/v0.10.2) - 2020-07-21

Somehow I lost track of the version numbers and we jumped straight to 0.10.2 from 0.10.0.

## Commits
- [[e9ac4d8](https://github.com/UC-Davis-molecular-computing/scadnano/commit/e9ac4d87e1421ec2db5dc9f5fe566b9a9b27cb38)]: changed heading level in README (David Doty) [#404](https://github.com/UC-Davis-molecular-computing/scadnano/pull/404)
- [[2aaacb6](https://github.com/UC-Davis-molecular-computing/scadnano/commit/2aaacb65ce5606ab1ff88efbeb923dba0a57704b)]: fixes [#395](https://github.com/UC-Davis-molecular-computing/scadnano/issues/395); setting "invert y axis" also inverts z axis in side view; this fixes chirality problem where backbone angles were not accurate. In the side view, it is now equivalent to rotating the side view by 180 degrees. (David Doty) [#404](https://github.com/UC-Davis-molecular-computing/scadnano/pull/404)
- [[2800b07](https://github.com/UC-Davis-molecular-computing/scadnano/commit/2800b07fd980e0e5a3c6193b504908d0ad152fee)]: bumped version (David Doty) [#404](https://github.com/UC-Davis-molecular-computing/scadnano/pull/404)

[Changes][v0.10.2]


<a id="v0.10.0-2"></a>
## [v0.10.0-2](https://github.com/UC-Davis-molecular-computing/scadnano/releases/tag/v0.10.0-2) - 2020-07-20

This version is mostly here to get some fixes in the tutorial, although there's a few app updates as well. Since I forgot to change the version number in the library (which outputs the version in the .sc file), I kept this at 0.10.0 for now.)

## Commits
- [[eb15816](https://github.com/UC-Davis-molecular-computing/scadnano/commit/eb158168d8b9a0c4db08446957f12fe3044d6839)]: closes [#396](https://github.com/UC-Davis-molecular-computing/scadnano/issues/396); add option to save design to localStorage periodically, and option to save design to localStorage unconditionally on exit (David Doty) [#398](https://github.com/UC-Davis-molecular-computing/scadnano/pull/398)
- [[9239659](https://github.com/UC-Davis-molecular-computing/scadnano/commit/92396593484731023306b725d41c8bc3cb64ec7f)]: bumped version (David Doty) [#398](https://github.com/UC-Davis-molecular-computing/scadnano/pull/398)
- [[e23710c](https://github.com/UC-Davis-molecular-computing/scadnano/commit/e23710cc3c954b814c1f7d9f7ac5f0bc4d09450c)]: turned off React DevTools (David Doty) [#398](https://github.com/UC-Davis-molecular-computing/scadnano/pull/398)
- [[6e62469](https://github.com/UC-Davis-molecular-computing/scadnano/commit/6e62469f48c733c71f34a51f6f3359c418d3d503)]: updated tutorial with instructions for how to unselect items and what Shift and Ctrl mean (David Doty) [#401](https://github.com/UC-Davis-molecular-computing/scadnano/pull/401)
- [[5d5f717](https://github.com/UC-Davis-molecular-computing/scadnano/commit/5d5f717005dca5d002c68be7c0e0d281561ae6ed)]: Update CONTRIBUTING.md (David Doty) [#401](https://github.com/UC-Davis-molecular-computing/scadnano/pull/401)
- [[4a2eea3](https://github.com/UC-Davis-molecular-computing/scadnano/commit/4a2eea379caf2139f1bf179d50ecf958ae9df818)]: added some details to CONTRIBUTING (David Doty) [#401](https://github.com/UC-Davis-molecular-computing/scadnano/pull/401)
- [[e301f65](https://github.com/UC-Davis-molecular-computing/scadnano/commit/e301f65149cca4a968641890fbc4501e4ca762b7)]: updated CONTRIBUTING (David Doty) [#401](https://github.com/UC-Davis-molecular-computing/scadnano/pull/401)
- [[f6f02a2](https://github.com/UC-Davis-molecular-computing/scadnano/commit/f6f02a27500a20dcb9801c764efbda0b6a3c9b0e)]: updated CONTRIBUTING with more accurate instructions above getting PRs approved (David Doty) [#401](https://github.com/UC-Davis-molecular-computing/scadnano/pull/401)
- [[dfc5c97](https://github.com/UC-Davis-molecular-computing/scadnano/commit/dfc5c972f8296a0180a37cc6480a7a70a4371c99)]: added link to CONTRIBUTING in README (David Doty) [#401](https://github.com/UC-Davis-molecular-computing/scadnano/pull/401)
- [[b7bc444](https://github.com/UC-Davis-molecular-computing/scadnano/commit/b7bc4443d33643e92e6ef1ab3703e37cfd000f32)]: Update fix-index.sh (David Doty) [#401](https://github.com/UC-Davis-molecular-computing/scadnano/pull/401)
- [[811489e](https://github.com/UC-Davis-molecular-computing/scadnano/commit/811489e3b656d7be72f5c48535ce3dd4093becdb)]: fixed link to sc file in tutorial (David Doty) [#401](https://github.com/UC-Davis-molecular-computing/scadnano/pull/401)
- [[4667e0f](https://github.com/UC-Davis-molecular-computing/scadnano/commit/4667e0fa0202e4d096ca15e8dcc73dad2f46f538)]: fixed link to completed design in tutorial (David Doty) [#401](https://github.com/UC-Davis-molecular-computing/scadnano/pull/401)

[Changes][v0.10.0-2]


<a id="v0.10.0"></a>
## [v0.10.0](https://github.com/UC-Davis-molecular-computing/scadnano/releases/tag/v0.10.0) - 2020-07-19

The default file extension has been changed from `.dna` to `.sc`. Most short file extensions are taken, but in this case, the most popular for `.dna` is [SnapGene](https://www.snapgene.com/), which is software for biological DNA, and for `.sc`, it's [SuperCollider](https://supercollider.github.io/), a music synthesis tool. There's much less chance that we'll be confused with SuperCollider than SnapGene. However, the web interface still recognizes `.sc` and `.dna` as file extensions for scadnano files that can be opened using the Menu->Load option, or dragged from a file browser onto the web browser with scadnano open. (One can still also drag cadnano `.json` files to import them.)

## Commits
- [[d1e2d98](https://github.com/UC-Davis-molecular-computing/scadnano/commit/d1e2d985475d5660415f0bd0502bfbe6b881d846)]: removed currently unused dumb actions that were used by mode-sensitive middleware (David Doty) [#397](https://github.com/UC-Davis-molecular-computing/scadnano/pull/397)
- [[0780d2d](https://github.com/UC-Davis-molecular-computing/scadnano/commit/0780d2d05c2ba307991e3e2b02b31c3cd5ef43a4)]: fixes [#392](https://github.com/UC-Davis-molecular-computing/scadnano/issues/392); update CSS styling rules on action SelectModesAdd (David Doty) [#397](https://github.com/UC-Davis-molecular-computing/scadnano/pull/397)
- [[9ed5498](https://github.com/UC-Davis-molecular-computing/scadnano/commit/9ed5498630df068fb9808f8668ec1c690afb9028)]: fixes [#379](https://github.com/UC-Davis-molecular-computing/scadnano/issues/379); displayed filename is now written/read in localStorage properly (David Doty) [#397](https://github.com/UC-Davis-molecular-computing/scadnano/pull/397)
- [[00521be](https://github.com/UC-Davis-molecular-computing/scadnano/commit/00521bea767b2ca66c7cc509bd69a8a92978d971)]: updated CONTRIBUTING with explanation of built_value inefficiency with OverReact re-renders (David Doty) [#397](https://github.com/UC-Davis-molecular-computing/scadnano/pull/397)
- [[2c49d07](https://github.com/UC-Davis-molecular-computing/scadnano/commit/2c49d0781f139594f807d7ed1ccaced3ddde1044)]: closes [#394](https://github.com/UC-Davis-molecular-computing/scadnano/issues/394); option to ignore scaffold when automatically computing helix rolls/positions based on crossovers (David Doty) [#397](https://github.com/UC-Davis-molecular-computing/scadnano/pull/397)
- [[610a390](https://github.com/UC-Davis-molecular-computing/scadnano/commit/610a390fedc492f6cff7b10eba98b78f05d1dec8)]: cleaned up design_side_rotation.dart to get rid of global variable access in render() (David Doty) [#397](https://github.com/UC-Davis-molecular-computing/scadnano/pull/397)
- [[9716775](https://github.com/UC-Davis-molecular-computing/scadnano/commit/97167753c3f7219bf1f9531d52b491c593e3c846)]: updated links to repo READMEs in help menu (David Doty) [#397](https://github.com/UC-Davis-molecular-computing/scadnano/pull/397)
- [[bd15231](https://github.com/UC-Davis-molecular-computing/scadnano/commit/bd152313dfccd55276e6c7587ca1eb27184ff332)]: closes [#369](https://github.com/UC-Davis-molecular-computing/scadnano/issues/369); changed default file extension to .sc; also changed name of DNADesign to Design (David Doty) [#397](https://github.com/UC-Davis-molecular-computing/scadnano/pull/397)
- [[cd86f47](https://github.com/UC-Davis-molecular-computing/scadnano/commit/cd86f47ee02ef36c738b92c189013ecbf5418783)]: bumped version to 0.10.0 to sync with Python package, which also changed to make .sc the default file extension (David Doty) [#397](https://github.com/UC-Davis-molecular-computing/scadnano/pull/397)
- [[84ebf36](https://github.com/UC-Davis-molecular-computing/scadnano/commit/84ebf36599e0411e4d26892de91b1f6c0f1e4680)]: updated CONTRIBUTING to explain to wait for checks to complete before merging (David Doty) [#397](https://github.com/UC-Davis-molecular-computing/scadnano/pull/397)

[Changes][v0.10.0]


<a id="v0.9.12"></a>
## [v0.9.12](https://github.com/UC-Davis-molecular-computing/scadnano/releases/tag/v0.9.12) - 2020-07-18

This version should speed up rendering on large designs. There are still some performance problems, so I'm keeping [#191](https://github.com/UC-Davis-molecular-computing/scadnano/issues/191) open while we continue to track those down. But it should be much faster than a few versions ago.

## Commits
- [[f41af5a](https://github.com/UC-Davis-molecular-computing/scadnano/commit/f41af5a4a4b6d8bb2bd9107225d3479e69837e03)]: make default max_offset on every helix equal to the max end of domain on any helix; closes [#351](https://github.com/UC-Davis-molecular-computing/scadnano/issues/351) (rishabhmudradi) [#385](https://github.com/UC-Davis-molecular-computing/scadnano/pull/385)
- [[96e037f](https://github.com/UC-Davis-molecular-computing/scadnano/commit/96e037f138630566db5389ab37e1ef37dbc62495)]: Fixing code in 'to_json_serializable' (rishabhmudradi) [#385](https://github.com/UC-Davis-molecular-computing/scadnano/pull/385)
- [[fef459d](https://github.com/UC-Davis-molecular-computing/scadnano/commit/fef459ddc0d784f3e2214c7a4b94421b88e240a3)]: Updating issue in 'to_json_serializable' (rishabhmudradi) [#385](https://github.com/UC-Davis-molecular-computing/scadnano/pull/385)
- [[fea18e2](https://github.com/UC-Davis-molecular-computing/scadnano/commit/fea18e2479d062e754a9b4054639d34963f7bf9a)]: Updating code to ensure all test cases pass. (rishabhmudradi) [#385](https://github.com/UC-Davis-molecular-computing/scadnano/pull/385)
- [[92782c0](https://github.com/UC-Davis-molecular-computing/scadnano/commit/92782c0ad6b3989c68defa2708a33b6c5976cb00)]: changed name of method from_file in tutorial to from_scadnano_file, its new name (David Doty) [#391](https://github.com/UC-Davis-molecular-computing/scadnano/pull/391)
- [[e23f53b](https://github.com/UC-Davis-molecular-computing/scadnano/commit/e23f53bc1cf6e88848b4f304d1749a15b7f98ca5)]: changed tutorial to link directly to raw file (David Doty) [#391](https://github.com/UC-Davis-molecular-computing/scadnano/pull/391)
- [[4606aad](https://github.com/UC-Davis-molecular-computing/scadnano/commit/4606aadf3df8dd7255941a743a507367b9bca799)]: updated tutorial to mention method of dragging file from file browser to open it in scadnano (David Doty) [#391](https://github.com/UC-Davis-molecular-computing/scadnano/pull/391)
- [[9eb1c9f](https://github.com/UC-Davis-molecular-computing/scadnano/commit/9eb1c9f58034ceda373546c18ee0d4ad668ca722)]: Adding 'default_helix_max_offsets' test and updating code (rishabhmudradi) [#385](https://github.com/UC-Davis-molecular-computing/scadnano/pull/385)
- [[504c47e](https://github.com/UC-Davis-molecular-computing/scadnano/commit/504c47e2a2583fb1b1a83992b80c1759a87ad6a8)]: updated to OverReact 3.7.0; changed to use PureComponentMixin instead of custom PureComponent (David Doty) [#391](https://github.com/UC-Davis-molecular-computing/scadnano/pull/391)
- [[0d3b8fb](https://github.com/UC-Davis-molecular-computing/scadnano/commit/0d3b8fb161fa6967d7136b8fd3bdc0fc3a82de23)]: switched back to custom implementation of PureComponent; new PureComponentMixin in OverReact uses only identical, not ==, so doesn't work for us (David Doty) [#390](https://github.com/UC-Davis-molecular-computing/scadnano/pull/390)
- [[4d53de8](https://github.com/UC-Davis-molecular-computing/scadnano/commit/4d53de849746c32204eb85e30b0c6ac7ea1b05a4)]: changed views in DesignMainStrands and under to use global variables in their event handlers to compute Actions to dispatch; this speeds up rendering because those variables no longer need to be passed in as props to the components if they do not affect its visual appearance, reducing the number of re-renders necessary (David Doty) [#390](https://github.com/UC-Davis-molecular-computing/scadnano/pull/390)
- [[11dd431](https://github.com/UC-Davis-molecular-computing/scadnano/commit/11dd4318ef793daa55392b40a6925c7a7d780f09)]: added some examples from Python package, and made very_large_origami an example that can be loaded from the menu (David Doty) [#390](https://github.com/UC-Davis-molecular-computing/scadnano/pull/390)
- [[b6002da](https://github.com/UC-Davis-molecular-computing/scadnano/commit/b6002da554443bd12a07f85e3c6f68949ea48f74)]: turned off Redux DevTools, which is expensive on large designs (David Doty) [#390](https://github.com/UC-Davis-molecular-computing/scadnano/pull/390)
- [[5bf1fa6](https://github.com/UC-Davis-molecular-computing/scadnano/commit/5bf1fa60dde2e6f1ea412076da32cd99331f0fc6)]: only population side_selected_helix_idxs for a Strand if only_display_selected_helices=true; fixes [#374](https://github.com/UC-Davis-molecular-computing/scadnano/issues/374) (David Doty) [#390](https://github.com/UC-Davis-molecular-computing/scadnano/pull/390)
- [[9ee50e2](https://github.com/UC-Davis-molecular-computing/scadnano/commit/9ee50e2e474316a64297d44c611fd522eb2a461f)]: bumped version (David Doty) [#390](https://github.com/UC-Davis-molecular-computing/scadnano/pull/390)

[Changes][v0.9.12]


<a id="v0.9.11"></a>
## [v0.9.11](https://github.com/UC-Davis-molecular-computing/scadnano/releases/tag/v0.9.11) - 2020-07-16

A few of the previous releases were broken due to some git synchonization nightmares we were having. It seems to be back on track now.

## Commits
- [[05bc17f](https://github.com/UC-Davis-molecular-computing/scadnano/commit/05bc17f2e17ad231edd0ade6bb76f68428628d36)]: fixed bug where scaffold/staple selected when selecting "all ends" select mode (David Doty) [#384](https://github.com/UC-Davis-molecular-computing/scadnano/pull/384)

[Changes][v0.9.11]


<a id="v0.9.9"></a>
## [v0.9.9](https://github.com/UC-Davis-molecular-computing/scadnano/releases/tag/v0.9.9) - 2020-07-15

## Commits
- [[261e8f0](https://github.com/UC-Davis-molecular-computing/scadnano/commit/261e8f0774c98ed0b672011159b290570ecc1ce4)]: fixed bug in clicking all ends select mode from improper resolution of merge conflicts on last PR; bumped version (David Doty) [#381](https://github.com/UC-Davis-molecular-computing/scadnano/pull/381)

[Changes][v0.9.9]


<a id="v0.9.8"></a>
## [v0.9.8](https://github.com/UC-Davis-molecular-computing/scadnano/releases/tag/v0.9.8) - 2020-07-15

## Commits
- [[9627b63](https://github.com/UC-Davis-molecular-computing/scadnano/commit/9627b63c44ff8f3439d5d233bfe3e1cde13fe6a5)]: fixed bug with removing strand select mode when clicking on "all ends" select mode; bumped version (David Doty) [#380](https://github.com/UC-Davis-molecular-computing/scadnano/pull/380)
- [[ddef0b0](https://github.com/UC-Davis-molecular-computing/scadnano/commit/ddef0b0ca045fb16f90fbeca5929b92185fcb573)]: Merge branch 'master' into dev (David Doty) [#380](https://github.com/UC-Davis-molecular-computing/scadnano/pull/380)

[Changes][v0.9.8]


<a id="v0.9.7-2"></a>
## [v0.9.7-2](https://github.com/UC-Davis-molecular-computing/scadnano/releases/tag/v0.9.7-2) - 2020-07-15

I messed up this merging this release by committing directly to master and then reverting it. So the release notes are not automatically generated now.

Briefly, this release handles this issue: [#370](https://github.com/UC-Davis-molecular-computing/scadnano/issues/370), which involved moving a state information about the current edit and select modes out of the view components, so that they do not need to be re-rendered when those modes change.

It involved significantly re-working the React/Redux action pipeline, because the view components now don't have enough state information to dispatch the proper actions, or know when they should be dispatched. Much of this is now handled in `mode_sensitive_actions_filter_middleware`.

It also required dynamically changing the CSS style rules (for highlighting selectable items) without re-rendering the view components to mark them as selectable.

I also forgot to bump the version number, so this version is 0.9.7-2.

To see all the commits that fixed it, see this PR: [#377](https://github.com/UC-Davis-molecular-computing/scadnano/issues/377)

[Changes][v0.9.7-2]


<a id="v0.9.7"></a>
## [v0.9.7](https://github.com/UC-Davis-molecular-computing/scadnano/releases/tag/v0.9.7) - 2020-07-10

## Commits
- [[02fb813](https://github.com/UC-Davis-molecular-computing/scadnano/commit/02fb813bd3dbe8c606e99c053cea9d2a7f328a8e)]: minor update to docs (David Doty) [#366](https://github.com/UC-Davis-molecular-computing/scadnano/pull/366)
- [[545e648](https://github.com/UC-Davis-molecular-computing/scadnano/commit/545e64892af642ae4cedbdf5ca3c4512b5f93652)]: Create CODEOWNERS (David Doty) [#366](https://github.com/UC-Davis-molecular-computing/scadnano/pull/366)
- [[006d742](https://github.com/UC-Davis-molecular-computing/scadnano/commit/006d742b64895e0d9018a3c8bf3295f1a621941d)]: trivial change to test new protected branches feature (David Doty) [#366](https://github.com/UC-Davis-molecular-computing/scadnano/pull/366)
- [[f81c82d](https://github.com/UC-Davis-molecular-computing/scadnano/commit/f81c82d2b0f9a63485483986fc8bd6e07225fde7)]: Update README.md (rishabhmudradi) [#344](https://github.com/UC-Davis-molecular-computing/scadnano/pull/344)
- [[6c88afe](https://github.com/UC-Davis-molecular-computing/scadnano/commit/6c88afea82573cd4bb96277bba9f3258db71fb41)]: Update README.md (rishabhmudradi) [#344](https://github.com/UC-Davis-molecular-computing/scadnano/pull/344)
- [[8153d2b](https://github.com/UC-Davis-molecular-computing/scadnano/commit/8153d2bae0ecb4e564781c4542da02a3f3f4eb04)]: formatted ReduxProvider for DesignSide (David Doty) [#366](https://github.com/UC-Davis-molecular-computing/scadnano/pull/366)
- [[4ccc0fc](https://github.com/UC-Davis-molecular-computing/scadnano/commit/4ccc0fc3282e43d322e1fc67a1639560d516bf59)]: added performance tips (David Doty) [#366](https://github.com/UC-Davis-molecular-computing/scadnano/pull/366)
- [[8419845](https://github.com/UC-Davis-molecular-computing/scadnano/commit/841984502f66f7eb2cf833a1460ecca70b16a3a2)]: changed Strand.from_json to substitute black for strand color if the color format is not recognized (David Doty) [#366](https://github.com/UC-Davis-molecular-computing/scadnano/pull/366)
- [[1a8052e](https://github.com/UC-Davis-molecular-computing/scadnano/commit/1a8052eccd297befb4a09022f9707284c7ec7a38)]: restricted analyzer version to <0.3.12 to fix compilation error after upgrade (David Doty) [#366](https://github.com/UC-Davis-molecular-computing/scadnano/pull/366)
- [[94900b9](https://github.com/UC-Davis-molecular-computing/scadnano/commit/94900b9327316ef08a5e8bdc288b5cb203e12204)]: tooltip for Domain shows its length (David Doty) [#366](https://github.com/UC-Davis-molecular-computing/scadnano/pull/366)
- [[5d241b1](https://github.com/UC-Davis-molecular-computing/scadnano/commit/5d241b10b0a81aaf906059be656d9cb6790750e9)]: add view option to hide helix circles/text in main view; closes [#310](https://github.com/UC-Davis-molecular-computing/scadnano/issues/310) (David Doty) [#350](https://github.com/UC-Davis-molecular-computing/scadnano/pull/350)
- [[70effc0](https://github.com/UC-Davis-molecular-computing/scadnano/commit/70effc0a15bc439200b3c652294ce47ca9e7d5ff)]: changed order of recipe steps in CONTRIBUTING (David Doty) [#366](https://github.com/UC-Davis-molecular-computing/scadnano/pull/366)
- [[05da826](https://github.com/UC-Davis-molecular-computing/scadnano/commit/05da826ecbb5df3623c5ef880eb8990d6571bbb3)]: fix bug where isNotEmpty is called on null return of DNADesign.domains_on_helix(helix_idx); fixes [#349](https://github.com/UC-Davis-molecular-computing/scadnano/issues/349) (David Doty) [#352](https://github.com/UC-Davis-molecular-computing/scadnano/pull/352)
- [[b7b80f7](https://github.com/UC-Davis-molecular-computing/scadnano/commit/b7b80f7e7f18255ccaa5d38d28a1002df29090af)]: updated styleguide in CONTRIBUTING (David Doty) [#366](https://github.com/UC-Davis-molecular-computing/scadnano/pull/366)
- [[72d9dc2](https://github.com/UC-Davis-molecular-computing/scadnano/commit/72d9dc2c2a52141d303146b7138df299da9e343a)]: updated README to give advice to Mac uses about delete key behaving differently (David Doty) [#366](https://github.com/UC-Davis-molecular-computing/scadnano/pull/366)
- [[841e083](https://github.com/UC-Davis-molecular-computing/scadnano/commit/841e083011a088145622987f16294de1cea1f6f1)]: fix bug when hiding main view helices and component unmounting references null element; fixes [#354](https://github.com/UC-Davis-molecular-computing/scadnano/issues/354) (David Doty) [#366](https://github.com/UC-Davis-molecular-computing/scadnano/pull/366)
- [[35919a5](https://github.com/UC-Davis-molecular-computing/scadnano/commit/35919a52f826e457a7a8693f3cd7264ef3dbf5c2)]: delete key on Mac can delete items, and is prevented from navigating to previous page; fixes [#353](https://github.com/UC-Davis-molecular-computing/scadnano/issues/353) (David Doty) [#366](https://github.com/UC-Davis-molecular-computing/scadnano/pull/366)
- [[acc73aa](https://github.com/UC-Davis-molecular-computing/scadnano/commit/acc73aa819100f6357de8b0cf3c3f16a225dcc56)]: add menu option to optionally show grid coordinates in side view; closes [#102](https://github.com/UC-Davis-molecular-computing/scadnano/issues/102) (rishabhmudradi) [#357](https://github.com/UC-Davis-molecular-computing/scadnano/pull/357)
- [[4263dc8](https://github.com/UC-Davis-molecular-computing/scadnano/commit/4263dc87d0bb1fb394f477b7051db63702fe63d0)]: add button to make all ends selectable with a single click; closes [#356](https://github.com/UC-Davis-molecular-computing/scadnano/issues/356) (David Doty) [#360](https://github.com/UC-Davis-molecular-computing/scadnano/pull/360)
- [[06fb8ba](https://github.com/UC-Davis-molecular-computing/scadnano/commit/06fb8babd140558a465d89aa560fdb72221d229f)]: Fixed all issues and reupdating (rishabhmudradi) [#357](https://github.com/UC-Davis-molecular-computing/scadnano/pull/357)
- [[d73ee66](https://github.com/UC-Davis-molecular-computing/scadnano/commit/d73ee66eb2ba5967a067960a3220df560ecb564f)]: Adding string grid_position_str (rishabhmudradi) [#357](https://github.com/UC-Davis-molecular-computing/scadnano/pull/357)
- [[b0904c0](https://github.com/UC-Davis-molecular-computing/scadnano/commit/b0904c08be56ef50e7fe985290d410197e0d1063)]: enhance options for specifying major tick marks; closes [#358](https://github.com/UC-Davis-molecular-computing/scadnano/issues/358); fix bug where loaded filename changes to empty.dna on refresh; fixes [#361](https://github.com/UC-Davis-molecular-computing/scadnano/issues/361) (David Doty) [#362](https://github.com/UC-Davis-molecular-computing/scadnano/pull/362)
- [[9ebe9a2](https://github.com/UC-Davis-molecular-computing/scadnano/commit/9ebe9a200ee1bfd7599b4ea1f009dd74184f19fa)]: fixed some bugs with React key errors, and made LoadDNADesign not a AppUIStateStorableAction (David Doty) [#366](https://github.com/UC-Davis-molecular-computing/scadnano/pull/366)
- [[9525a62](https://github.com/UC-Davis-molecular-computing/scadnano/commit/9525a62e3658ae5e8b8ef9ef0b5f5d6e4d01e95e)]: fix bug where helix offsets are displayed at y coordinate 0, no matter the helix; fixes [#363](https://github.com/UC-Davis-molecular-computing/scadnano/issues/363) (David Doty) [#366](https://github.com/UC-Davis-molecular-computing/scadnano/pull/366)
- [[ea0b78b](https://github.com/UC-Davis-molecular-computing/scadnano/commit/ea0b78bae59c17e3a0dd6f5079bc611c786d7ce9)]: added discussion of middleware to CONTRIBUTING (David Doty) [#366](https://github.com/UC-Davis-molecular-computing/scadnano/pull/366)
- [[83080c9](https://github.com/UC-Davis-molecular-computing/scadnano/commit/83080c9bc80432a4debc0debb5a380b7aa8378b5)]: changed edit mode description of ends in README (David Doty) [#366](https://github.com/UC-Davis-molecular-computing/scadnano/pull/366)
- [[a8bf5cd](https://github.com/UC-Davis-molecular-computing/scadnano/commit/a8bf5cda5d247635b965d871092e343ae197b74b)]: add option to not save/not save DNADesign in localStorage on every edit; closes [#348](https://github.com/UC-Davis-molecular-computing/scadnano/issues/348) (rishabhmudradi) [#365](https://github.com/UC-Davis-molecular-computing/scadnano/pull/365)
- [[7c5bcb7](https://github.com/UC-Davis-molecular-computing/scadnano/commit/7c5bcb7cb5cd3712f3c591d82071f0b91cfd17de)]: Fixing all required issues (rishabhmudradi) [#365](https://github.com/UC-Davis-molecular-computing/scadnano/pull/365)
- [[9356dd3](https://github.com/UC-Davis-molecular-computing/scadnano/commit/9356dd3de13eaf8800c6c45f485ac63d451acdc2)]: bumped version (David Doty) [#366](https://github.com/UC-Davis-molecular-computing/scadnano/pull/366)

[Changes][v0.9.7]


<a id="v0.9.6"></a>
## [v0.9.6](https://github.com/UC-Davis-molecular-computing/scadnano/releases/tag/v0.9.6) - 2020-07-04

Also closes [#337](https://github.com/UC-Davis-molecular-computing/scadnano/issues/337), set up automated deployment from `dev` into a dev site. Now, whenever a change is commited to the [dev branch](https://github.com/UC-Davis-molecular-computing/scadnano/tree/dev), it will be automatically deployed to https://scadnano.org/dev/.

## Commits
- [[6a74b7a](https://github.com/UC-Davis-molecular-computing/scadnano/commit/6a74b7a6d7ce1c339daa4e35ea6208a5ea69c077)]: update explanation of semantic versioning in README (David Doty) [#343](https://github.com/UC-Davis-molecular-computing/scadnano/pull/343)
- [[fa7466b](https://github.com/UC-Davis-molecular-computing/scadnano/commit/fa7466b775fb8154e69cf5a7ab701f4316eeb678)]: text of error message caught by ErrorBoundary is now selectable; fixes [#140](https://github.com/UC-Davis-molecular-computing/scadnano/issues/140) (David Doty) [#338](https://github.com/UC-Davis-molecular-computing/scadnano/pull/338)
- [[bb439d8](https://github.com/UC-Davis-molecular-computing/scadnano/commit/bb439d81ee2aed1fedb6a5b02cc1527075648e60)]: removed dead code (David Doty) [#343](https://github.com/UC-Davis-molecular-computing/scadnano/pull/343)
- [[3fa3a72](https://github.com/UC-Davis-molecular-computing/scadnano/commit/3fa3a72f4c4cd889f80e60119aa25ee7815e5e14)]: add right-click context menu to side-view helices; closes [#311](https://github.com/UC-Davis-molecular-computing/scadnano/issues/311) (David Doty) [#341](https://github.com/UC-Davis-molecular-computing/scadnano/pull/341)
- [[b0ea0cf](https://github.com/UC-Davis-molecular-computing/scadnano/commit/b0ea0cf799d58517cf38575b83e8633dc0169351)]: fixed unit tests that broke on last commit (David Doty) [#341](https://github.com/UC-Davis-molecular-computing/scadnano/pull/341)
- [[09b16b0](https://github.com/UC-Davis-molecular-computing/scadnano/commit/09b16b06d0e40266dae7cc978b57f5de93a2865e)]: make width of File menu just enough to fit all entries on one line; fixes [#339](https://github.com/UC-Davis-molecular-computing/scadnano/issues/339) (David Doty) [#343](https://github.com/UC-Davis-molecular-computing/scadnano/pull/343)
- [[374c5ce](https://github.com/UC-Davis-molecular-computing/scadnano/commit/374c5ce70cf3156c032fccfed0e50eae01b51f7f)]: fixed typos in CONTRIBUTING (David Doty) [#343](https://github.com/UC-Davis-molecular-computing/scadnano/pull/343)
- [[a9c32a5](https://github.com/UC-Davis-molecular-computing/scadnano/commit/a9c32a50a227d7383d5b826b5be0ac28b37828c3)]: Update CONTRIBUTING.md (David Doty) [#343](https://github.com/UC-Davis-molecular-computing/scadnano/pull/343)
- [[8ae845d](https://github.com/UC-Davis-molecular-computing/scadnano/commit/8ae845dcbb19906c2607e167f8a067338919afcc)]: Create gh-pages-dev.yml (Benjamin Lee) [#342](https://github.com/UC-Davis-molecular-computing/scadnano/pull/342)
- [[1a8898a](https://github.com/UC-Davis-molecular-computing/scadnano/commit/1a8898a82f025c76c002bd9a6ff4d819bdc9cd2a)]: Update master deployment to preserve dev deployment (Benjamin Lee) [#342](https://github.com/UC-Davis-molecular-computing/scadnano/pull/342)
- [[0b3d317](https://github.com/UC-Davis-molecular-computing/scadnano/commit/0b3d317b1668d859567aa413f5929d5833b6886a)]: fixed newline in README (David Doty) [#343](https://github.com/UC-Davis-molecular-computing/scadnano/pull/343)
- [[287341d](https://github.com/UC-Davis-molecular-computing/scadnano/commit/287341d7ec8cdee7574a3a3c5a99b7e4005ef16e)]: bumped version and added explanation of stable/dev branches to README (David Doty) [#343](https://github.com/UC-Davis-molecular-computing/scadnano/pull/343)

[Changes][v0.9.6]


<a id="v0.9.4"></a>
## [v0.9.4](https://github.com/UC-Davis-molecular-computing/scadnano/releases/tag/v0.9.4) - 2020-07-03

## Commits
- [[ae63db9](https://github.com/UC-Davis-molecular-computing/scadnano/commit/ae63db9fddd17e6d8a85c4e2d6b84fab075ab5c6)]: added tutorial on React/Redux/built_value to CONTRIBUTING (David Doty) [#336](https://github.com/UC-Davis-molecular-computing/scadnano/pull/336)
- [[5eab6ce](https://github.com/UC-Davis-molecular-computing/scadnano/commit/5eab6ce6236c7d831ba133064c09ba33cee67df7)]: moved drop file code from app.dart to view.dart (David Doty) [#336](https://github.com/UC-Davis-molecular-computing/scadnano/pull/336)
- [[48c17ea](https://github.com/UC-Davis-molecular-computing/scadnano/commit/48c17ea8f6e4d88f03e7deb067b6aa7832d5822e)]: fixed loopout at end of strand generates awkard error (fixes [#200](https://github.com/UC-Davis-molecular-computing/scadnano/issues/200)) (David Doty) [#336](https://github.com/UC-Davis-molecular-computing/scadnano/pull/336)
- [[7a80ac9](https://github.com/UC-Davis-molecular-computing/scadnano/commit/7a80ac917d9509654b399ae89a1038af0767696d)]: moved code to be done after save_file into callback (David Doty) [#336](https://github.com/UC-Davis-molecular-computing/scadnano/pull/336)
- [[a397e59](https://github.com/UC-Davis-molecular-computing/scadnano/commit/a397e59f042723c3a346a348a6b9a406dd0d364d)]: updated citation for paper from arXiv to DNA 26 (David Doty) [#336](https://github.com/UC-Davis-molecular-computing/scadnano/pull/336)
- [[ecee71b](https://github.com/UC-Davis-molecular-computing/scadnano/commit/ecee71b135f39b2e448cf11a6612a92e38d7446c)]: added more explanation of MVU to CONTRIBUTING (David Doty) [#336](https://github.com/UC-Davis-molecular-computing/scadnano/pull/336)
- [[6837404](https://github.com/UC-Davis-molecular-computing/scadnano/commit/68374049b05263106eba37f23f277a5b72bb123d)]: updated CONTRIBUTING with warnings about adding serialization support (David Doty) [#336](https://github.com/UC-Davis-molecular-computing/scadnano/pull/336)
- [[293c461](https://github.com/UC-Davis-molecular-computing/scadnano/commit/293c4610a5b15aacfb5a3d152721d0be088c75bc)]: added some rules to help when implementing a new Action to CONTRIBUTING (David Doty) [#336](https://github.com/UC-Davis-molecular-computing/scadnano/pull/336)
- [[63a7794](https://github.com/UC-Davis-molecular-computing/scadnano/commit/63a7794f33dfc7969593ac4daa543e7711797deb)]: added item about adding new view components to display new state in CONTRIBUTING recipe (David Doty) [#336](https://github.com/UC-Davis-molecular-computing/scadnano/pull/336)
- [[0d800a4](https://github.com/UC-Davis-molecular-computing/scadnano/commit/0d800a41e3a5395b2237796f10e61feb757f0cc8)]: added example for how to modify view in CONTRIBUTING (David Doty) [#336](https://github.com/UC-Davis-molecular-computing/scadnano/pull/336)
- [[b2f4011](https://github.com/UC-Davis-molecular-computing/scadnano/commit/b2f401103116aa55f8a2acc1a8bc77ce2018106d)]: warn user if attempting to close with unsaved work; closes [#335](https://github.com/UC-Davis-molecular-computing/scadnano/issues/335) (David Doty) [#336](https://github.com/UC-Davis-molecular-computing/scadnano/pull/336)
- [[4d89153](https://github.com/UC-Davis-molecular-computing/scadnano/commit/4d89153e8ba5359803f872ee066060b4e6d53cae)]: removed statement about CONTRIBUTING being guidelines instead of rules; most of them really are rules (David Doty) [#336](https://github.com/UC-Davis-molecular-computing/scadnano/pull/336)
- [[49e1ff4](https://github.com/UC-Davis-molecular-computing/scadnano/commit/49e1ff460f1aecd0a235cf886dacb4f5e003ea12)]: spelling error in CONTRIBUTING (David Doty) [#336](https://github.com/UC-Davis-molecular-computing/scadnano/pull/336)
- [[2130103](https://github.com/UC-Davis-molecular-computing/scadnano/commit/2130103f112171ebfc153d9613f7288b926f0954)]: minor updates to CONTRIBUTING (David Doty) [#336](https://github.com/UC-Davis-molecular-computing/scadnano/pull/336)
- [[c46e055](https://github.com/UC-Davis-molecular-computing/scadnano/commit/c46e055a1b8dd5a8811d54d278d11f6d833f14fa)]: minor changes to CONTRIBUTING (David Doty) [#336](https://github.com/UC-Davis-molecular-computing/scadnano/pull/336)
- [[bc589dd](https://github.com/UC-Davis-molecular-computing/scadnano/commit/bc589ddbe089f635d27bc9bca6df9f4c927bb6d0)]: bumped version (David Doty) [#336](https://github.com/UC-Davis-molecular-computing/scadnano/pull/336)

[Changes][v0.9.4]


<a id="v0.9.3-2"></a>
## [v0.9.3-2](https://github.com/UC-Davis-molecular-computing/scadnano/releases/tag/v0.9.3-2) - 2020-07-02

## Commits
- [[9b1f2e6](https://github.com/UC-Davis-molecular-computing/scadnano/commit/9b1f2e6a53987f3d8ccae8a31495be0a63049da3)]: Update README.md (David Doty) [#333](https://github.com/UC-Davis-molecular-computing/scadnano/pull/333)
- [[6017c5e](https://github.com/UC-Davis-molecular-computing/scadnano/commit/6017c5e95402eb849585bb887d947b77700823b6)]: Now using _initializeBuilder to set default values of AppUIStateStorable. (David Doty) [#333](https://github.com/UC-Davis-molecular-computing/scadnano/pull/333)
- [[ac77e4b](https://github.com/UC-Davis-molecular-computing/scadnano/commit/ac77e4b307a3822ac15847a06a77b6a9e8817f8e)]: removed word "opinionated" from README (David Doty) [#333](https://github.com/UC-Davis-molecular-computing/scadnano/pull/333)
- [[5b2068c](https://github.com/UC-Davis-molecular-computing/scadnano/commit/5b2068c53094609849afef1f85c5d6c4cdf10366)]: bumped OverReact minimum to 3.6.0, added _initializeBuilder to classes that have a default instance defined as canonical way to set default values for fields (David Doty) [#333](https://github.com/UC-Davis-molecular-computing/scadnano/pull/333)
- [[240b7db](https://github.com/UC-Davis-molecular-computing/scadnano/commit/240b7db0451d8cedee865b410a7d2a694224e200)]: fixed bug with incorrect x position in setting gridless 3D position of parallel helices from crossovers between pairs of helices (fixes [#331](https://github.com/UC-Davis-molecular-computing/scadnano/issues/331)) (David Doty) [#333](https://github.com/UC-Davis-molecular-computing/scadnano/pull/333)
- [[4b5d02c](https://github.com/UC-Davis-molecular-computing/scadnano/commit/4b5d02c9a03cf56356bc8773d0845c9e54608206)]: refactored MenuNumber into its own React component and refactored modification font size to be one (David Doty) [#333](https://github.com/UC-Davis-molecular-computing/scadnano/pull/333)
- [[9f9c880](https://github.com/UC-Davis-molecular-computing/scadnano/commit/9f9c880f8300d11a68dc10fd7177e417619f095a)]: refactored view menu into sub-menus in between dividers (David Doty) [#333](https://github.com/UC-Davis-molecular-computing/scadnano/pull/333)
- [[441e1ef](https://github.com/UC-Davis-molecular-computing/scadnano/commit/441e1efd22e0c47c582ac0115bf6c2b295635a42)]: minor cleanup of menu callbacks (David Doty) [#333](https://github.com/UC-Davis-molecular-computing/scadnano/pull/333)
- [[f9e7df1](https://github.com/UC-Davis-molecular-computing/scadnano/commit/f9e7df16132805bd546bb808114a0a317f34283c)]: add option in View menu to change font size of major tick offset and major tick widths (closes [#309](https://github.com/UC-Davis-molecular-computing/scadnano/issues/309)) (David Doty) [#333](https://github.com/UC-Davis-molecular-computing/scadnano/pull/333)
- [[d560fcb](https://github.com/UC-Davis-molecular-computing/scadnano/commit/d560fcbc693b697aab24ad912093d6881ed5d57b)]: fixed bug where changing grid does not redraw main view helices (fixes [#246](https://github.com/UC-Davis-molecular-computing/scadnano/issues/246)) (David Doty) [#333](https://github.com/UC-Davis-molecular-computing/scadnano/pull/333)
- [[0eb8000](https://github.com/UC-Davis-molecular-computing/scadnano/commit/0eb800084cb880b6b84ca1799f6d4ae12ff0380e)]: fixed bug in GridChange_none_to_square that had incorrect expected svg_position (David Doty) [#333](https://github.com/UC-Davis-molecular-computing/scadnano/pull/333)
- [[aac3eda](https://github.com/UC-Davis-molecular-computing/scadnano/commit/aac3edae0fb31c72a32757e47ecbc1b39d3ccc23)]: issue alert when attempting to convert from gridless design to grid where two helices will map to the same grid position (fixes [#332](https://github.com/UC-Davis-molecular-computing/scadnano/issues/332)) (David Doty) [#333](https://github.com/UC-Davis-molecular-computing/scadnano/pull/333)
- [[85e333a](https://github.com/UC-Davis-molecular-computing/scadnano/commit/85e333a94dc0fad588c899ef4f709a3e279a0d18)]: bumped version (David Doty) [#333](https://github.com/UC-Davis-molecular-computing/scadnano/pull/333)

[Changes][v0.9.3-2]


<a id="v0.9.3-1"></a>
## [v0.9.3-1](https://github.com/UC-Davis-molecular-computing/scadnano/releases/tag/v0.9.3-1) - 2020-06-29

So that we don't have to bump the version on the Python repo every time we put out a new version on the Dart repo, and vice versa, I'm going to try this convention: `MAJOR.MINOR.PATCH-REALLYMINOR`, where we don't bother keeping the REALLYMINOR versions in sync. bumping anything else means that both repos should put out a new version, for example for the web interface to display something that was just implemented in the Python package.

## Commits
- [[672a0cc](https://github.com/UC-Davis-molecular-computing/scadnano/commit/672a0ccec50b95c185e7288843950b14ea8368f4)]: added instructions to CONTRIBUTING.md for automatic versioning (David Doty) [#330](https://github.com/UC-Davis-molecular-computing/scadnano/pull/330)
- [[44e0895](https://github.com/UC-Davis-molecular-computing/scadnano/commit/44e0895546cec1399bfc0e3cdaea094f2aff6e46)]: added note to CONTRIBUTING.md about PyPI .tar.gz files being ignored by git (David Doty) [#330](https://github.com/UC-Davis-molecular-computing/scadnano/pull/330)
- [[1f87255](https://github.com/UC-Davis-molecular-computing/scadnano/commit/1f872552de2c0b1080f7d94131f35b4f2f81a348)]: cleaned up some code and tooltip hover text for menu items (David Doty) [#330](https://github.com/UC-Davis-molecular-computing/scadnano/pull/330)
- [[ae43ba3](https://github.com/UC-Davis-molecular-computing/scadnano/commit/ae43ba3e7f42c94aa35d6c6071bbe278da7ffd12)]: closes [#327](https://github.com/UC-Davis-molecular-computing/scadnano/issues/327) (invert side view y-axis when "Invert y axis" option is selected) (David Doty) [#330](https://github.com/UC-Davis-molecular-computing/scadnano/pull/330)
- [[6f4673a](https://github.com/UC-Davis-molecular-computing/scadnano/commit/6f4673a35c5c87bb5fac9e6bdaaba254078ef6b9)]: closes [#328](https://github.com/UC-Davis-molecular-computing/scadnano/issues/328) (display major tick offsets directly above base to the right of the tick); closes [#329](https://github.com/UC-Davis-molecular-computing/scadnano/issues/329) (display major tick widths below helix) (David Doty) [#330](https://github.com/UC-Davis-molecular-computing/scadnano/pull/330)
- [[550c170](https://github.com/UC-Davis-molecular-computing/scadnano/commit/550c170642334c799106af07b6f6296590f70e49)]: fixed bug when major_tick_distance is not specified in JSON for either the design or for individual helices and grid is none; now defaults to showing no major ticks in this case (David Doty) [#330](https://github.com/UC-Davis-molecular-computing/scadnano/pull/330)
- [[d65f545](https://github.com/UC-Davis-molecular-computing/scadnano/commit/d65f545a29dc354d4da96b3b8a0b1d5e36a8cc5a)]: fixed bug with default DNADesign not having major_tick_distance specified (David Doty) [#330](https://github.com/UC-Davis-molecular-computing/scadnano/pull/330)
- [[7a66d11](https://github.com/UC-Davis-molecular-computing/scadnano/commit/7a66d111313f784732b39f82dced8c948d0e29c1)]: bumped version (David Doty) [#330](https://github.com/UC-Davis-molecular-computing/scadnano/pull/330)

[Changes][v0.9.3-1]


<a id="v0.9.3"></a>
## [v0.9.3: Testing out automated release](https://github.com/UC-Davis-molecular-computing/scadnano/releases/tag/v0.9.3) - 2020-06-28

The comments below (under the heading "Commits") were part of commit messages, to help me test out how much gets included.

Although the GitHub web interface abbreviates long commit messages, the full commit message is included below for each.

However, for one of the commits, there is also a commit description, which is not included. So we should make sure that everything we want people to see in the automatically generated release notes is included in the commit message.

Users can read the description by clicking on the link to the commit or the pull request, but if we put anything in there, then the commit message should say something like "click on commit/PR for more details".

## Commits
- [[167cc3c](https://github.com/UC-Davis-molecular-computing/scadnano/commit/167cc3ca1115baf5ed79164d9967786852f47a2e)]: bumped version from 0.9.2 to 0.9.3. There are no other changes with this, but I want to keep the version in line with the Python repo, and also test out the automatic releasing we are using on GitHub to make sure that it automatically includes this comment. (David Doty) [#326](https://github.com/UC-Davis-molecular-computing/scadnano/pull/326)
- [[3a26ef4](https://github.com/UC-Davis-molecular-computing/scadnano/commit/3a26ef41e386024c85e8f81f5aa2c690dbbfe022)]: This commit tests the commit messages. I want to see what happens when I have a long comment that GitHub abbreviates, to see if the comment makes it in to the release notes. This is the last sentence of the long top-level comment. (David Doty) [#326](https://github.com/UC-Davis-molecular-computing/scadnano/pull/326)

[Changes][v0.9.3]


<a id="v0.9.2"></a>
## [v0.9.2](https://github.com/UC-Davis-molecular-computing/scadnano/releases/tag/v0.9.2) - 2020-06-28

This is the first release that has automated release notes, but since the previous one didn't they weren't automatically generated. Future releases should be automatically documented here. I'm manually pasting in changes from PR [#325](https://github.com/UC-Davis-molecular-computing/scadnano/issues/325) 


[@dave-doty](https://github.com/dave-doty)
minor
5c0798e
[@dave-doty](https://github.com/dave-doty)
minor
4bbfa03
[@dave-doty](https://github.com/dave-doty)
added error-checking code in DNADesign …
d440ab6
also fixed bugs related to calculation of default values for max_offset
fixes [#318](https://github.com/UC-Davis-molecular-computing/scadnano/issues/318): fix bug where min_offset not properly calculated if unspecified and some domains have negative offsets
[@dave-doty](https://github.com/dave-doty)
fixed bug related to min_offset and position.x
dd09e59
[@dave-doty](https://github.com/dave-doty)
fixed bug related to min_offset when grid is not none
4025c04
[@dave-doty](https://github.com/dave-doty)
changed default grid to none …
a09410a
Also give better error message when helix idx's repeat in json file.
[@dave-doty](https://github.com/dave-doty)
updated README with chained method calls example
862848e
[@dave-doty](https://github.com/dave-doty)
added check for null values in Helix.max_offset and Helix.major_ticks… …
c9f0cc7
… to be able to read codenano files
[@dave-doty](https://github.com/dave-doty)
ignore codenano.html
139a08b
[@dave-doty](https://github.com/dave-doty)
fixes [#322](https://github.com/UC-Davis-molecular-computing/scadnano/issues/322): accept filenames ending in .json
8e62e7e
[@dave-doty](https://github.com/dave-doty)
moved Python code into Python repo README
6ecab56
[@dave-doty](https://github.com/dave-doty)
removed scadnano.py from web
2efd407
[@dave-doty](https://github.com/dave-doty)
added code for reading/writing Geometry parameters field in DNADesign …
d380cda
However, currently the values are not affecting the view, which is still based on hard-coded constants.
[@dave-doty](https://github.com/dave-doty)
fixed bug in Helix constructor
90525d7
[@dave-doty](https://github.com/dave-doty)
closes [#319](https://github.com/UC-Davis-molecular-computing/scadnano/issues/319): add Geometry parameters field to DNADesign
5d5a868
[@dave-doty](https://github.com/dave-doty)
closes [#308](https://github.com/UC-Davis-molecular-computing/scadnano/issues/308): add option to invert y-axis in side and main views
7317a4b
[@UnHumbleBen](https://github.com/UnHumbleBen)
Create release.yml
ba7e457


[Changes][v0.9.2]


<a id="v0.9.0"></a>
## [v0.9.0](https://github.com/UC-Davis-molecular-computing/scadnano/releases/tag/v0.9.0) - 2020-06-13

Swapped role of `x` and `z` in `Helix.position` to match that of codenano.

`y` still has the same meaning: increasing moves down the main view and side view.

Increasing `x` now means go right in the main view, and go into the screen in the side view.

Increasing `z` now means go right in the side view, and go out of the screen in the main view.

Grid-based designs should still work simply by re-running the script using v0.9.0 or later of the Python library: https://github.com/UC-Davis-molecular-computing/scadnano-python-package/releases/tag/v0.9.0

However, Python scripts that set position manually in a gridless design using the old meanings of `x` and `z`, will need to be re-written to swap the roles of `x` and `z` in `Helix.position`.

[Changes][v0.9.0]


<a id="v0.8.0"></a>
## [v0.8.0](https://github.com/UC-Davis-molecular-computing/scadnano/releases/tag/v0.8.0) - 2020-06-04

Removed support for Helix.rotation and Helix.rotation_anchor.

Removed pitch, roll, and yaw from Helix.position, and made them top-level fields in Helix.

See https://github.com/UC-Davis-molecular-computing/scadnano/blob/master/README.md for description of current data model.

[Changes][v0.8.0]


[v1.0.0]: https://github.com/UC-Davis-molecular-computing/scadnano/compare/v0.22.1...v1.0.0
[v0.22.1]: https://github.com/UC-Davis-molecular-computing/scadnano/compare/v0.22.0...v0.22.1
[v0.22.0]: https://github.com/UC-Davis-molecular-computing/scadnano/compare/v0.21.2...v0.22.0
[v0.21.2]: https://github.com/UC-Davis-molecular-computing/scadnano/compare/v0.21.1...v0.21.2
[v0.21.1]: https://github.com/UC-Davis-molecular-computing/scadnano/compare/v0.21.0...v0.21.1
[v0.21.0]: https://github.com/UC-Davis-molecular-computing/scadnano/compare/v0.20.5...v0.21.0
[v0.20.5]: https://github.com/UC-Davis-molecular-computing/scadnano/compare/v0.20.4...v0.20.5
[v0.20.4]: https://github.com/UC-Davis-molecular-computing/scadnano/compare/v0.20.2...v0.20.4
[v0.20.2]: https://github.com/UC-Davis-molecular-computing/scadnano/compare/v0.20.0...v0.20.2
[v0.20.0]: https://github.com/UC-Davis-molecular-computing/scadnano/compare/v0.19.4...v0.20.0
[v0.19.4]: https://github.com/UC-Davis-molecular-computing/scadnano/compare/v0.19.3...v0.19.4
[v0.19.3]: https://github.com/UC-Davis-molecular-computing/scadnano/compare/v0.19.2...v0.19.3
[v0.19.2]: https://github.com/UC-Davis-molecular-computing/scadnano/compare/v0.19.1...v0.19.2
[v0.19.1]: https://github.com/UC-Davis-molecular-computing/scadnano/compare/v0.19.0...v0.19.1
[v0.19.0]: https://github.com/UC-Davis-molecular-computing/scadnano/compare/v0.18.10...v0.19.0
[v0.18.10]: https://github.com/UC-Davis-molecular-computing/scadnano/compare/v0.18.9...v0.18.10
[v0.18.9]: https://github.com/UC-Davis-molecular-computing/scadnano/compare/v0.18.8...v0.18.9
[v0.18.8]: https://github.com/UC-Davis-molecular-computing/scadnano/compare/v0.18.7...v0.18.8
[v0.18.7]: https://github.com/UC-Davis-molecular-computing/scadnano/compare/v0.18.6...v0.18.7
[v0.18.6]: https://github.com/UC-Davis-molecular-computing/scadnano/compare/v0.18.5...v0.18.6
[v0.18.5]: https://github.com/UC-Davis-molecular-computing/scadnano/compare/v0.18.4...v0.18.5
[v0.18.4]: https://github.com/UC-Davis-molecular-computing/scadnano/compare/v0.18.3...v0.18.4
[v0.18.3]: https://github.com/UC-Davis-molecular-computing/scadnano/compare/v0.18.2...v0.18.3
[v0.18.2]: https://github.com/UC-Davis-molecular-computing/scadnano/compare/v0.18.1...v0.18.2
[v0.18.1]: https://github.com/UC-Davis-molecular-computing/scadnano/compare/v0.18.0...v0.18.1
[v0.18.0]: https://github.com/UC-Davis-molecular-computing/scadnano/compare/v0.17.13...v0.18.0
[v0.17.13]: https://github.com/UC-Davis-molecular-computing/scadnano/compare/v0.17.12...v0.17.13
[v0.17.12]: https://github.com/UC-Davis-molecular-computing/scadnano/compare/v0.17.11...v0.17.12
[v0.17.11]: https://github.com/UC-Davis-molecular-computing/scadnano/compare/v0.17.10...v0.17.11
[v0.17.10]: https://github.com/UC-Davis-molecular-computing/scadnano/compare/v0.17.9...v0.17.10
[v0.17.9]: https://github.com/UC-Davis-molecular-computing/scadnano/compare/v0.17.8...v0.17.9
[v0.17.8]: https://github.com/UC-Davis-molecular-computing/scadnano/compare/v0.17.7...v0.17.8
[v0.17.7]: https://github.com/UC-Davis-molecular-computing/scadnano/compare/v0.17.6...v0.17.7
[v0.17.6]: https://github.com/UC-Davis-molecular-computing/scadnano/compare/v0.17.5...v0.17.6
[v0.17.5]: https://github.com/UC-Davis-molecular-computing/scadnano/compare/v0.17.4...v0.17.5
[v0.17.4]: https://github.com/UC-Davis-molecular-computing/scadnano/compare/v0.17.2...v0.17.4
[v0.17.2]: https://github.com/UC-Davis-molecular-computing/scadnano/compare/v0.17.1...v0.17.2
[v0.17.1]: https://github.com/UC-Davis-molecular-computing/scadnano/compare/v0.17.0...v0.17.1
[v0.17.0]: https://github.com/UC-Davis-molecular-computing/scadnano/compare/v0.16.3...v0.17.0
[v0.16.3]: https://github.com/UC-Davis-molecular-computing/scadnano/compare/v0.16.2...v0.16.3
[v0.16.2]: https://github.com/UC-Davis-molecular-computing/scadnano/compare/v0.16.1...v0.16.2
[v0.16.1]: https://github.com/UC-Davis-molecular-computing/scadnano/compare/v0.16.0...v0.16.1
[v0.16.0]: https://github.com/UC-Davis-molecular-computing/scadnano/compare/v0.15.3...v0.16.0
[v0.15.3]: https://github.com/UC-Davis-molecular-computing/scadnano/compare/v0.15.2...v0.15.3
[v0.15.2]: https://github.com/UC-Davis-molecular-computing/scadnano/compare/v0.15.1...v0.15.2
[v0.15.1]: https://github.com/UC-Davis-molecular-computing/scadnano/compare/v0.15.0...v0.15.1
[v0.15.0]: https://github.com/UC-Davis-molecular-computing/scadnano/compare/v0.14.0...v0.15.0
[v0.14.0]: https://github.com/UC-Davis-molecular-computing/scadnano/compare/v0.13.4...v0.14.0
[v0.13.4]: https://github.com/UC-Davis-molecular-computing/scadnano/compare/v0.13.3...v0.13.4
[v0.13.3]: https://github.com/UC-Davis-molecular-computing/scadnano/compare/v0.13.2...v0.13.3
[v0.13.2]: https://github.com/UC-Davis-molecular-computing/scadnano/compare/v0.13.1...v0.13.2
[v0.13.1]: https://github.com/UC-Davis-molecular-computing/scadnano/compare/v0.13.0...v0.13.1
[v0.13.0]: https://github.com/UC-Davis-molecular-computing/scadnano/compare/v0.12.2...v0.13.0
[v0.12.2]: https://github.com/UC-Davis-molecular-computing/scadnano/compare/v0.12.1...v0.12.2
[v0.12.1]: https://github.com/UC-Davis-molecular-computing/scadnano/compare/v0.12.0...v0.12.1
[v0.12.0]: https://github.com/UC-Davis-molecular-computing/scadnano/compare/v0.11.3...v0.12.0
[v0.11.3]: https://github.com/UC-Davis-molecular-computing/scadnano/compare/v0.11.2...v0.11.3
[v0.11.2]: https://github.com/UC-Davis-molecular-computing/scadnano/compare/v0.11.0...v0.11.2
[v0.11.0]: https://github.com/UC-Davis-molecular-computing/scadnano/compare/v0.10.2...v0.11.0
[v0.10.2]: https://github.com/UC-Davis-molecular-computing/scadnano/compare/v0.10.0-2...v0.10.2
[v0.10.0-2]: https://github.com/UC-Davis-molecular-computing/scadnano/compare/v0.10.0...v0.10.0-2
[v0.10.0]: https://github.com/UC-Davis-molecular-computing/scadnano/compare/v0.9.12...v0.10.0
[v0.9.12]: https://github.com/UC-Davis-molecular-computing/scadnano/compare/v0.9.11...v0.9.12
[v0.9.11]: https://github.com/UC-Davis-molecular-computing/scadnano/compare/v0.9.9...v0.9.11
[v0.9.9]: https://github.com/UC-Davis-molecular-computing/scadnano/compare/v0.9.8...v0.9.9
[v0.9.8]: https://github.com/UC-Davis-molecular-computing/scadnano/compare/v0.9.7-2...v0.9.8
[v0.9.7-2]: https://github.com/UC-Davis-molecular-computing/scadnano/compare/v0.9.7...v0.9.7-2
[v0.9.7]: https://github.com/UC-Davis-molecular-computing/scadnano/compare/v0.9.6...v0.9.7
[v0.9.6]: https://github.com/UC-Davis-molecular-computing/scadnano/compare/v0.9.4...v0.9.6
[v0.9.4]: https://github.com/UC-Davis-molecular-computing/scadnano/compare/v0.9.3-2...v0.9.4
[v0.9.3-2]: https://github.com/UC-Davis-molecular-computing/scadnano/compare/v0.9.3-1...v0.9.3-2
[v0.9.3-1]: https://github.com/UC-Davis-molecular-computing/scadnano/compare/v0.9.3...v0.9.3-1
[v0.9.3]: https://github.com/UC-Davis-molecular-computing/scadnano/compare/v0.9.2...v0.9.3
[v0.9.2]: https://github.com/UC-Davis-molecular-computing/scadnano/compare/v0.9.0...v0.9.2
[v0.9.0]: https://github.com/UC-Davis-molecular-computing/scadnano/compare/v0.8.0...v0.9.0
[v0.8.0]: https://github.com/UC-Davis-molecular-computing/scadnano/tree/v0.8.0

<!-- Generated by https://github.com/rhysd/changelog-from-release v3.9.1 -->
