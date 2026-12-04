import 'package:material_ui/material_ui.dart';

import '../data/chemistry_repository.dart';
import '../state/chem_state.dart';
import '../theme/chem_theme.dart';
import '../widgets/chem_modals.dart';
import '../widgets/chem_painters.dart';

class LessonsScreen extends StatefulWidget {
  final ChemState state;

  const LessonsScreen({super.key, required this.state});

  @override
  State<LessonsScreen> createState() => _LessonsScreenState();
}

class _LessonsScreenState extends State<LessonsScreen> {
  bool _flashFlipped = false;

  @override
  Widget build(BuildContext context) {
    final state = widget.state;
    final c = ChemColors.of(state.isDark);

    // Level 3: Smart Concept Reader
    if (state.selectedChapterId != null && state.selectedConceptIndex != null) {
      final ch = ChemistryRepository.chapters.firstWhere(
        (e) => e.id == state.selectedChapterId,
      );
      final con = ch.concepts[state.selectedConceptIndex!];
      final isDone = state.completedConcepts.contains(con.code);
      final isSaved = state.savedConcepts.contains(con.code);

      return ListView(
        padding: const EdgeInsets.fromLTRB(18, 4, 18, 108),
        children: [
          Row(
            children: [
              _PillAction(
                label: '← Ch ${ch.id}',
                colors: c,
                onTap: () {
                  setState(() => _flashFlipped = false);
                  state.closeConcept();
                },
              ),
              const Spacer(),
              _PillAction(
                label: 'A−',
                colors: c,
                onTap: () => state.adjustFontSize(-1.5),
              ),
              const SizedBox(width: 6),
              _PillAction(
                label: 'A+',
                colors: c,
                onTap: () => state.adjustFontSize(1.5),
              ),
              const SizedBox(width: 6),
              _PillAction(
                label: isSaved ? '★' : '☆',
                colors: c,
                onTap: () => state.toggleConceptSaved(con.code),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: c.surface,
              borderRadius: BorderRadius.circular(22),
              border: Border.all(color: c.border),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      'CONCEPT ${con.code} • ${con.readMinutes} MIN',
                      style: TextStyle(
                        fontSize: 10.5,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 0.6,
                        color: c.primary,
                      ),
                    ),
                    const Spacer(),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 3,
                      ),
                      decoration: BoxDecoration(
                        color: isDone ? c.okSoft : c.ochreSoft,
                        borderRadius: BorderRadius.circular(7),
                      ),
                      child: Text(
                        isDone ? 'ဖတ်ပြီး ✓' : 'Reading',
                        style: TextStyle(
                          fontSize: 10.5,
                          fontWeight: FontWeight.w700,
                          color: isDone ? c.ok : c.ochre,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  con.title,
                  style: TextStyle(
                    fontSize: 18.5,
                    fontWeight: FontWeight.w900,
                    color: c.ink,
                    height: 1.3,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  con.mmTitle,
                  style: TextStyle(fontSize: 13, color: c.ink2),
                ),
                const SizedBox(height: 12),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 12,
                  ),
                  decoration: BoxDecoration(
                    color: c.surface2,
                    borderRadius: BorderRadius.circular(12),
                    border: Border(
                      left: BorderSide(color: c.primary, width: 3),
                    ),
                  ),
                  child: Text(
                    con.equation,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: c.ink,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  con.note,
                  style: TextStyle(
                    fontSize: state.readerFontSize,
                    height: 1.82,
                    color: c.ink,
                  ),
                ),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    style: FilledButton.styleFrom(
                      backgroundColor: c.primary,
                      foregroundColor: c.primaryFg,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 14,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    onPressed: () => showConceptMoviePlayer(
                      context: context,
                      title: '${con.code} ${con.title}',
                    ),
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'ရုပ်ရှင် Animation အစအဆုံး ကြည့်မည် (0:20)',
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        Icon(Icons.play_arrow_rounded, size: 20),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),

          // Tap-to-Flip Key Term Flashcard
          InkWell(
            onTap: () => setState(() => _flashFlipped = !_flashFlipped),
            borderRadius: BorderRadius.circular(18),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 220),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: _flashFlipped ? c.ochreSoft : c.primarySoft,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: _flashFlipped ? c.ochre : c.primary),
              ),
              child: Column(
                children: [
                  Text(
                    _flashFlipped
                        ? 'ANSWER (TAP TO FLIP BACK)'
                        : 'QUICK FLASHCARD (TAP TO REVEAL)',
                    style: TextStyle(
                      fontSize: 10.5,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 0.6,
                      color: _flashFlipped ? c.ochre : c.primary,
                    ),
                  ),
                  const SizedBox(height: 7),
                  Text(
                    _flashFlipped ? con.flashBack : con.flashFront,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      height: 1.55,
                      color: c.ink,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),

          // Mark Complete Button
          SizedBox(
            width: double.infinity,
            child: OutlinedButton(
              style: OutlinedButton.styleFrom(
                backgroundColor: isDone ? c.ok : c.surface,
                foregroundColor: isDone ? Colors.white : c.primary,
                side: BorderSide(color: isDone ? c.ok : c.primary),
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              onPressed: () => state.toggleConceptDone(con.code),
              child: Text(
                isDone
                    ? '✓ ဤ Concept ကို ဖတ်ပြီးကြောင်း မှတ်သားပြီး'
                    : 'ဖတ်ပြီးကြောင်း မှတ်သားမည် (Mark Complete)',
                style: const TextStyle(fontWeight: FontWeight.w800),
              ),
            ),
          ),
        ],
      );
    }

    // Level 2: Visual Timeline Concept Stepper
    if (state.selectedChapterId != null) {
      final ch = ChemistryRepository.chapters.firstWhere(
        (e) => e.id == state.selectedChapterId,
      );
      return ListView(
        padding: const EdgeInsets.fromLTRB(18, 4, 18, 108),
        children: [
          Align(
            alignment: Alignment.centerLeft,
            child: _PillAction(
              label: '← အခန်း ၈ ခန်းသို့',
              colors: c,
              onTap: () => state.openChapter(null),
            ),
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: c.surface,
              borderRadius: BorderRadius.circular(22),
              border: Border.all(color: c.border),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'CHAPTER 0${ch.id} • ${ch.concepts.length} CONCEPTS • ${ch.totalMinutes} MIN',
                  style: TextStyle(
                    fontSize: 10.5,
                    fontWeight: FontWeight.w800,
                    color: c.primary,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  ch.enTitle,
                  style: TextStyle(
                    fontSize: 17.5,
                    fontWeight: FontWeight.w900,
                    color: c.ink,
                  ),
                ),
                Text(
                  ch.mmTitle,
                  style: TextStyle(fontSize: 12.5, color: c.ink2),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          ...List.generate(ch.concepts.length, (idx) {
            final con = ch.concepts[idx];
            final done = state.completedConcepts.contains(con.code);
            return InkWell(
              onTap: () {
                setState(() => _flashFlipped = false);
                state.openConcept(ch.id, idx);
              },
              borderRadius: BorderRadius.circular(18),
              child: Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Column(
                      children: [
                        Container(
                          width: 28,
                          height: 28,
                          decoration: BoxDecoration(
                            color: done ? c.ok : c.surface,
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: done ? c.ok : c.primary,
                              width: 2,
                            ),
                          ),
                          alignment: Alignment.center,
                          child: Text(
                            done ? '✓' : '${idx + 1}',
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w800,
                              color: done ? Colors.white : c.primary,
                            ),
                          ),
                        ),
                        if (idx < ch.concepts.length - 1)
                          Container(
                            width: 2,
                            height: 62,
                            margin: const EdgeInsets.only(top: 4),
                            color: c.borderStrong,
                          ),
                      ],
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: c.surface,
                          borderRadius: BorderRadius.circular(18),
                          border: Border.all(color: c.border),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '${con.code} ${con.title}',
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w800,
                                color: c.ink,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              con.mmTitle,
                              style: TextStyle(fontSize: 12, color: c.ink2),
                            ),
                            const SizedBox(height: 8),
                            Wrap(
                              spacing: 6,
                              children: [
                                _MiniTag(
                                  label: '${con.readMinutes} min',
                                  bg: c.surface2,
                                  fg: c.ink2,
                                ),
                                _MiniTag(
                                  label: '▶ Movie',
                                  bg: c.ochreSoft,
                                  fg: c.ochre,
                                ),
                                _MiniTag(
                                  label: 'Flashcard',
                                  bg: c.surface2,
                                  fg: c.ink2,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          }),
        ],
      );
    }

    // Level 1: Continue Reading Banner + Branch Filters + 2-Column Chapter Grid
    final branches = [
      (id: 'all', label: 'အားလုံး (8)'),
      (id: 'physical', label: 'Physical (Ch 1–5)'),
      (id: 'inorganic', label: 'Inorganic (Ch 6–7)'),
      (id: 'organic', label: 'Organic (Ch 8)'),
    ];
    final chapters = ChemistryRepository.chapters
        .where(
          (ch) =>
              state.branchFilter == 'all' || ch.branch == state.branchFilter,
        )
        .toList();
    final totalConcepts = ChemistryRepository.chapters.fold<int>(
      0,
      (acc, ch) => acc + ch.concepts.length,
    );
    final pct = totalConcepts == 0
        ? 0
        : ((state.completedConcepts.length / totalConcepts) * 100).round();

    return ListView(
      padding: const EdgeInsets.fromLTRB(18, 4, 18, 108),
      children: [
        // Continue Reading Banner
        Container(
          padding: const EdgeInsets.all(17),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xFF243F69), Color(0xFF1A2F4F)],
            ),
            borderRadius: BorderRadius.circular(24),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 3,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFFF5C37C)
                                .withValues(alpha: 0.16),
                            borderRadius: BorderRadius.circular(99),
                          ),
                          child: const Text(
                            'GRADE 12 CHEMISTRY',
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w800,
                              color: Color(0xFFF5C37C),
                            ),
                          ),
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          '1.1 Ionic Bonding & Transfer',
                          style: TextStyle(
                            fontSize: 16.5,
                            fontWeight: FontWeight.w900,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          'Chapter 1 • လက်ရှိလေ့လာနေဆဲ Concept',
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.white.withValues(alpha: 0.8),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: const Color(0xFFE0A458),
                        width: 3,
                      ),
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      '$pct%',
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w900,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              InkWell(
                onTap: () => state.openConcept(1, 0),
                borderRadius: BorderRadius.circular(13),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 11,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(13),
                  ),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'ဆက်လက်ဖတ်ရှုမည် (Continue Reading)',
                        style: TextStyle(
                          fontSize: 12.5,
                          fontWeight: FontWeight.w800,
                          color: Colors.white,
                        ),
                      ),
                      Icon(
                        Icons.arrow_forward_rounded,
                        color: Colors.white,
                        size: 17,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),

        // Branch Filter Pills
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: branches.map((b) {
              final active = state.branchFilter == b.id;
              return Padding(
                padding: const EdgeInsets.only(right: 7),
                child: InkWell(
                  onTap: () => state.setBranchFilter(b.id),
                  borderRadius: BorderRadius.circular(99),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 7,
                    ),
                    decoration: BoxDecoration(
                      color: active ? c.primary : c.surface,
                      borderRadius: BorderRadius.circular(99),
                      border: Border.all(color: active ? c.primary : c.border),
                    ),
                    child: Text(
                      b.label,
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
        const SizedBox(height: 12),

        // 2-Column Chapter Grid
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: chapters.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 11,
            crossAxisSpacing: 11,
            childAspectRatio: 0.86,
          ),
          itemBuilder: (context, idx) {
            final ch = chapters[idx];
            final doneInCh = ch.concepts
                .where((con) => state.completedConcepts.contains(con.code))
                .length;
            final ratio = ch.concepts.isEmpty
                ? 0.0
                : doneInCh / ch.concepts.length;

            return InkWell(
              onTap: () => state.openChapter(ch.id),
              borderRadius: BorderRadius.circular(22),
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: c.surface,
                  borderRadius: BorderRadius.circular(22),
                  border: Border.all(color: c.border),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      height: 60,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: c.surface2,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Stack(
                        children: [
                          Positioned.fill(
                            child: CustomPaint(
                              painter: ChapterArtPainter(
                                chapterId: ch.id,
                                color: c.primary,
                              ),
                            ),
                          ),
                          Positioned(
                            top: 6,
                            left: 7,
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 6,
                                vertical: 2,
                              ),
                              decoration: BoxDecoration(
                                color: c.surface,
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: Text(
                                'CH 0${ch.id}',
                                style: TextStyle(
                                  fontSize: 9,
                                  fontWeight: FontWeight.w800,
                                  color: c.primary,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 9),
                    Text(
                      ch.enTitle,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w800,
                        height: 1.25,
                        color: c.ink,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      ch.mmTitle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(fontSize: 10.5, color: c.ink2),
                    ),
                    const Spacer(),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(99),
                      child: LinearProgressIndicator(
                        value: ratio == 0 ? 0.12 : ratio,
                        minHeight: 3.5,
                        backgroundColor: c.surface2,
                        valueColor: AlwaysStoppedAnimation(c.primary),
                      ),
                    ),
                    const SizedBox(height: 6),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          '${ch.concepts.length} Concepts',
                          style: TextStyle(
                            fontSize: 9.5,
                            fontWeight: FontWeight.w700,
                            color: c.ochre,
                          ),
                        ),
                        Text(
                          '${ch.totalMinutes} min',
                          style: TextStyle(
                            fontSize: 9.5,
                            fontWeight: FontWeight.w700,
                            color: c.ink3,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}

class _PillAction extends StatelessWidget {
  final String label;
  final ChemColors colors;
  final VoidCallback onTap;

  const _PillAction({
    required this.label,
    required this.colors,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(99),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
        decoration: BoxDecoration(
          color: colors.surface,
          borderRadius: BorderRadius.circular(99),
          border: Border.all(color: colors.border),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w700,
            color: colors.primary,
          ),
        ),
      ),
    );
  }
}

class _MiniTag extends StatelessWidget {
  final String label;
  final Color bg;
  final Color fg;

  const _MiniTag({required this.label, required this.bg, required this.fg});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        label,
        style: TextStyle(fontSize: 10, fontWeight: FontWeight.w700, color: fg),
      ),
    );
  }
}
