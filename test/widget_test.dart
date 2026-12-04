import 'package:flutter_test/flutter_test.dart';
import 'package:sy_kaung_chemistry/data/chemistry_repository.dart';
import 'package:sy_kaung_chemistry/main.dart';

void main() {
  test(
    'Repository has all 8 Grade 12 chapters, 118 elements, and molar mass',
    () {
      expect(ChemistryRepository.chapters.length, 8);
      expect(ChemistryRepository.all118Elements.length, 118);
      final res = ChemistryRepository.calculateMolarMass('H2SO4');
      expect(res.error, isNull);
      expect(res.total, closeTo(98.07, 0.05));
    },
  );

  testWidgets('SyKaungChemistryApp renders cleanly', (tester) async {
    await tester.pumpWidget(const SyKaungChemistryApp());
    await tester.pump();
    expect(find.text('SY Kaung Chemistry'), findsOneWidget);
  });
}
