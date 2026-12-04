import 'package:material_ui/material_ui.dart';

import '../data/chemistry_repository.dart';
import '../state/chem_state.dart';
import '../theme/chem_theme.dart';

class ToolsSavedScreen extends StatefulWidget {
  final ChemState state;

  const ToolsSavedScreen({super.key, required this.state});

  @override
  State<ToolsSavedScreen> createState() => _ToolsSavedScreenState();
}

class _ToolsSavedScreenState extends State<ToolsSavedScreen> {
  late final TextEditingController _formulaCtrl;

  @override
  void initState() {
    super.initState();
    _formulaCtrl = TextEditingController(text: widget.state.molarFormula);
  }

  @override
  void dispose() {
    _formulaCtrl.dispose();
    super.dispose();
  }

  void _pickPreset(String f) {
    _formulaCtrl.text = f;
    widget.state.setMolarFormula(f);
  }

  @override
  Widget build(BuildContext context) {
    final state = widget.state;
    final c = ChemColors.of(state.isDark);
    final res = ChemistryRepository.calculateMolarMass(state.molarFormula);

    final savedItems = <({int chId, int conIdx, ConceptModel concept})>[];
    for (final ch in ChemistryRepository.chapters) {
      for (int i = 0; i < ch.concepts.length; i++) {
        if (state.savedConcepts.contains(ch.concepts[i].code)) {
          savedItems.add((chId: ch.id, conIdx: i, concept: ch.concepts[i]));
        }
      }
    }

    const presets = ['H2SO4', 'NaOH', 'CaCO3', 'KMnO4', 'C6H12O6'];

    return ListView(
      padding: const EdgeInsets.fromLTRB(18, 4, 18, 108),
      children: [
        // 1. Live Molar Mass Calculator
        Container(
          padding: const EdgeInsets.all(17),
          decoration: BoxDecoration(
            color: c.surface,
            borderRadius: BorderRadius.circular(22),
            border: Border.all(color: c.border),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'MOLAR MASS CALCULATOR',
                style: TextStyle(
                  fontSize: 10.5,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 0.6,
                  color: c.primary,
                ),
              ),
              const SizedBox(height: 3),
              Text(
                'မော်လီကျူးဒြပ်ထု တွက်စက် (g/mol)',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w900,
                  color: c.ink,
                ),
              ),
              const SizedBox(height: 11),
              TextField(
                controller: _formulaCtrl,
                onChanged: state.setMolarFormula,
                style: TextStyle(
                  fontSize: 14.5,
                  fontWeight: FontWeight.w700,
                  color: c.ink,
                ),
                decoration: InputDecoration(
                  hintText: 'Formula ရိုက်ပါ (ဥပမာ H2SO4)',
                  hintStyle: TextStyle(color: c.ink3),
                  filled: true,
                  fillColor: c.surface2,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide(color: c.border),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide(color: c.border),
                  ),
                ),
              ),
              const SizedBox(height: 9),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: presets.map((f) {
                    final active = state.molarFormula == f;
                    return Padding(
                      padding: const EdgeInsets.only(right: 6),
                      child: InkWell(
                        onTap: () => _pickPreset(f),
                        borderRadius: BorderRadius.circular(99),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 11,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: active ? c.primary : c.surface2,
                            borderRadius: BorderRadius.circular(99),
                          ),
                          child: Text(
                            f,
                            style: TextStyle(
                              fontSize: 11.5,
                              fontWeight: FontWeight.w700,
                              color: active ? c.primaryFg : c.ink2,
                            ),
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
              const SizedBox(height: 11),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(13),
                decoration: BoxDecoration(
                  color: c.primarySoft,
                  borderRadius: BorderRadius.circular(14),
                  border: Border(left: BorderSide(color: c.primary, width: 3)),
                ),
                child: res.error != null
                    ? Text(
                        res.error!,
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                          color: c.err,
                        ),
                      )
                    : Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '${state.molarFormula} = ${res.total.toStringAsFixed(2)} g/mol',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w900,
                              color: c.primary,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            res.detail,
                            style: TextStyle(fontSize: 11.5, color: c.ink2),
                          ),
                        ],
                      ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),

        // 2. Bookmarked Concepts
        Container(
          padding: const EdgeInsets.all(17),
          decoration: BoxDecoration(
            color: c.surface,
            borderRadius: BorderRadius.circular(22),
            border: Border.all(color: c.border),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'BOOKMARKED CONCEPTS (${savedItems.length})',
                style: TextStyle(
                  fontSize: 10.5,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 0.6,
                  color: c.ochre,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'သိမ်းဆည်းထားသော မှတ်စုများ',
                style: TextStyle(
                  fontSize: 15.5,
                  fontWeight: FontWeight.w900,
                  color: c.ink,
                ),
              ),
              const SizedBox(height: 10),
              if (savedItems.isEmpty)
                Text(
                  'သင်ခန်းစာ Concept တိုင်းမှာ ☆ နှိပ်ပြီး ဒီနေရာမှာ သိမ်းထားနိုင်ပါတယ်။',
                  style: TextStyle(fontSize: 12.5, color: c.ink2),
                )
              else
                ...savedItems.map(
                  (item) => InkWell(
                    onTap: () => state.openConcept(item.chId, item.conIdx),
                    borderRadius: BorderRadius.circular(14),
                    child: Container(
                      margin: const EdgeInsets.only(bottom: 8),
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: c.surface2,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 5,
                            ),
                            decoration: BoxDecoration(
                              color: c.primarySoft,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              item.concept.code,
                              style: TextStyle(
                                fontSize: 11.5,
                                fontWeight: FontWeight.w800,
                                color: c.primary,
                              ),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  item.concept.title,
                                  style: TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w800,
                                    color: c.ink,
                                  ),
                                ),
                                Text(
                                  item.concept.equation,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(fontSize: 11, color: c.ink2),
                                ),
                              ],
                            ),
                          ),
                          Icon(Icons.star_rounded, color: c.ochre, size: 19),
                        ],
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: 12),

        // 3. Exam Constants & Formulas
        Container(
          padding: const EdgeInsets.all(17),
          decoration: BoxDecoration(
            color: c.surface,
            borderRadius: BorderRadius.circular(22),
            border: Border.all(color: c.border),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'EXAM CONSTANTS & FORMULAS',
                style: TextStyle(
                  fontSize: 10.5,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 0.6,
                  color: c.primary,
                ),
              ),
              const SizedBox(height: 10),
              _FormulaRow(
                text: 'Nₐ = 6.022 × 10²³ mol⁻¹  |  R = 8.314 J/mol·K',
                colors: c,
              ),
              _FormulaRow(
                text: 'ΔH° = ΣΔH°f(products) − ΣΔH°f(reactants)',
                colors: c,
              ),
              _FormulaRow(
                text: 'pH = −log[H₃O⁺]  |  K_w = 1.0 × 10⁻¹⁴',
                colors: c,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _FormulaRow extends StatelessWidget {
  final String text;
  final ChemColors colors;

  const _FormulaRow({required this.text, required this.colors});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: colors.surface2,
        borderRadius: BorderRadius.circular(10),
        border: Border(left: BorderSide(color: colors.primary, width: 3)),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w700,
          color: colors.ink,
        ),
      ),
    );
  }
}
