import 'package:material_ui/material_ui.dart';

import '../data/chemistry_repository.dart';
import '../state/chem_state.dart';
import '../theme/chem_theme.dart';
import '../widgets/chem_modals.dart';

class PeriodicScreen extends StatelessWidget {
  final ChemState state;

  const PeriodicScreen({super.key, required this.state});

  Color _familyBg(String fam, ChemColors c) {
    switch (fam) {
      case 'alkali':
        return c.ochreSoft;
      case 'trans':
        return c.primarySoft;
      case 'nonmetal':
        return c.okSoft;
      case 'noble':
        return c.plumSoft;
      default:
        return c.errSoft;
    }
  }

  Color _familyDot(String fam, ChemColors c) {
    switch (fam) {
      case 'alkali':
        return c.ochre;
      case 'trans':
        return c.primary;
      case 'nonmetal':
        return c.ok;
      case 'noble':
        return c.plum;
      default:
        return c.err;
    }
  }

  @override
  Widget build(BuildContext context) {
    final c = ChemColors.of(state.isDark);
    final elements = ChemistryRepository.all118Elements;
    final map = <String, ElementInfo>{
      for (final e in elements) '${e.row}-${e.col}': e,
    };
    final sz = state.ptTileSize;

    final cats = [
      (id: 'all', lbl: 'All 118'),
      (id: 'alkali', lbl: 'Alkali'),
      (id: 'trans', lbl: 'Transition'),
      (id: 'nonmetal', lbl: 'Non-Metals'),
      (id: 'noble', lbl: 'Noble Gas'),
      (id: 'lanth', lbl: 'f-Block'),
    ];

    return ListView(
      padding: const EdgeInsets.fromLTRB(18, 4, 18, 108),
      children: [
        // Search + Zoom Controls
        Row(
          children: [
            Expanded(
              child: TextField(
                onChanged: state.setPtQuery,
                style: TextStyle(
                  fontSize: 13.5,
                  fontWeight: FontWeight.w600,
                  color: c.ink,
                ),
                decoration: InputDecoration(
                  hintText: 'Search 118 (Fe, Cu, 29...)',
                  hintStyle: TextStyle(color: c.ink3),
                  prefixIcon: Icon(
                    Icons.search_rounded,
                    color: c.ink3,
                    size: 19,
                  ),
                  filled: true,
                  fillColor: c.surface,
                  contentPadding: const EdgeInsets.symmetric(vertical: 10),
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
            ),
            const SizedBox(width: 8),
            Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: c.surface,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: c.border),
              ),
              child: Row(
                children: [
                  _ZoomBtn(
                    label: '−',
                    colors: c,
                    onTap: () => state.zoomPeriodic(-6),
                  ),
                  const SizedBox(width: 4),
                  _ZoomBtn(
                    label: '+',
                    colors: c,
                    onTap: () => state.zoomPeriodic(6),
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),

        // 6 Category Filters
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: cats.map((ct) {
              final active = state.ptCategory == ct.id;
              return Padding(
                padding: const EdgeInsets.only(right: 7),
                child: InkWell(
                  onTap: () => state.setPtCategory(ct.id),
                  borderRadius: BorderRadius.circular(99),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 11,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: active ? c.primary : c.surface,
                      borderRadius: BorderRadius.circular(99),
                      border: Border.all(color: active ? c.primary : c.border),
                    ),
                    child: Text(
                      ct.lbl,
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
        const SizedBox(height: 10),

        // Horizontally Scrollable 18-Column IUPAC Table (All 118 Elements)
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Group Header Row (1..18)
              Row(
                children: [
                  const SizedBox(width: 24),
                  ...List.generate(
                    18,
                    (idx) => SizedBox(
                      width: sz + 4,
                      height: 20,
                      child: Center(
                        child: Text(
                          '${idx + 1}',
                          style: TextStyle(
                            fontSize: 9.5,
                            fontWeight: FontWeight.w800,
                            color: c.ink3,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              // Periods 1..7 + Lanthanides (8) + Actinides (9)
              ...List.generate(9, (rIdx) {
                final row = rIdx + 1;
                final rowLabel = row <= 7 ? '$row' : (row == 8 ? 'La' : 'Ac');
                return Padding(
                  padding: EdgeInsets.only(top: row == 8 ? 10 : 4),
                  child: Row(
                    children: [
                      SizedBox(
                        width: 24,
                        height: sz + 4,
                        child: Center(
                          child: Text(
                            rowLabel,
                            style: TextStyle(
                              fontSize: 9.5,
                              fontWeight: FontWeight.w800,
                              color: c.ink3,
                            ),
                          ),
                        ),
                      ),
                      ...List.generate(18, (cIdx) {
                        final col = cIdx + 1;
                        final el = map['$row-$col'];
                        if (el == null) {
                          return SizedBox(width: sz + 4, height: sz + 4);
                        }
                        final q = state.ptQuery.trim().toLowerCase();
                        final matchQ =
                            q.isEmpty ||
                            el.symbol.toLowerCase().contains(q) ||
                            '${el.number}' == q;
                        final matchC =
                            state.ptCategory == 'all' ||
                            el.family == state.ptCategory;
                        final visible = matchQ && matchC;

                        return Padding(
                          padding: const EdgeInsets.only(right: 4),
                          child: Opacity(
                            opacity: visible ? 1.0 : 0.22,
                            child: InkWell(
                              onTap: () => showElementBohrSheet(
                                context: context,
                                element: el,
                                isDark: state.isDark,
                              ),
                              borderRadius: BorderRadius.circular(10),
                              child: Container(
                                width: sz,
                                height: sz + 4,
                                decoration: BoxDecoration(
                                  color: _familyBg(el.family, c),
                                  borderRadius: BorderRadius.circular(10),
                                  border: Border.all(color: c.border),
                                ),
                                child: Stack(
                                  children: [
                                    Positioned(
                                      top: 3,
                                      left: 5,
                                      child: Text(
                                        '${el.number}',
                                        style: TextStyle(
                                          fontSize: 8,
                                          fontWeight: FontWeight.w700,
                                          color: c.ink2,
                                        ),
                                      ),
                                    ),
                                    Positioned(
                                      top: 4,
                                      right: 4,
                                      child: Container(
                                        width: 5,
                                        height: 5,
                                        decoration: BoxDecoration(
                                          color: _familyDot(el.family, c),
                                          shape: BoxShape.circle,
                                        ),
                                      ),
                                    ),
                                    Center(
                                      child: Padding(
                                        padding: const EdgeInsets.only(top: 6),
                                        child: Text(
                                          el.symbol,
                                          style: TextStyle(
                                            fontSize: 13.5,
                                            fontWeight: FontWeight.w900,
                                            color: c.ink,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        );
                      }),
                    ],
                  ),
                );
              }),
            ],
          ),
        ),
      ],
    );
  }
}

class _ZoomBtn extends StatelessWidget {
  final String label;
  final ChemColors colors;
  final VoidCallback onTap;

  const _ZoomBtn({
    required this.label,
    required this.colors,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        width: 28,
        height: 28,
        decoration: BoxDecoration(
          color: colors.surface2,
          borderRadius: BorderRadius.circular(8),
        ),
        alignment: Alignment.center,
        child: Text(
          label,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w900,
            color: colors.ink,
          ),
        ),
      ),
    );
  }
}
