import 'package:scadnano_state_actions/src/util_state.dart' as util_state;
import 'package:test/test.dart';

main() {
  group('check_dna_sequence', () {
    test('accepts the wildcard ? in a sequence (issue #1298)', () {
      expect(() => util_state.check_dna_sequence('ACGT????'), returnsNormally);
      expect(() => util_state.check_dna_sequence('ACGT????acgt'), returnsNormally);
      expect(() => util_state.check_dna_sequence('?'), returnsNormally);
    });

    test('still refuses other symbols, lists ? as allowed and shows no HTML tags', () {
      expect(
        () => util_state.check_dna_sequence('ACGT?X'),
        throwsA(
          isA<FormatException>().having(
            (e) => e.message,
            'message',
            allOf(
              isNot(contains('<pre>')),
              isNot(contains('</pre>')),
              contains('a c g t A C G T ?'),
              contains('but it contains the symbol X'),
            ),
          ),
        ),
      );
    });

    test('still refuses an empty sequence', () {
      expect(() => util_state.check_dna_sequence(' \n\t '), throwsA(isA<FormatException>()));
    });
  });
}
