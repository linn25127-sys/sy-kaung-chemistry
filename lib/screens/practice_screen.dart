import 'package:material_ui/material_ui.dart';

import '../data/chemistry_repository.dart';
import '../state/chem_state.dart';
import '../theme/chem_theme.dart';

class PracticeScreen extends StatefulWidget {
  final ChemState state;

  const PracticeScreen({super.key, required this.state});

  @override
  State<PracticeScreen> createState() => _PracticeScreenState();
}

class _PracticeScreenState extends State<PracticeScreen> {
  int _qIdx = 0;
  String? _selectedAnswer;
  bool? _wasCorrect;
  final TextEditingController _fillCtrl = TextEditingController();

  @override
  void dispose() {
    _fillCtrl.dispose();
    super.dispose();
  }

  void _resetQuestion() {
    setState(() {
      _selectedAnswer = null;
      _wasCorrect = null;
      _fillCtrl.clear();
    });
  }

  void _submitAnswer(QuizItem item, String chosen) {
    if (_selectedAnswer != null) return;
    final ok = item.type == 'fill'
        ? chosen.trim().toLowerCase() == item.answer.toLowerCase()
        : chosen == item.answer;
    setState(() {
      _selectedAnswer = chosen;
      _wasCorrect = ok;
    });
    widget.state.recordAnswer(item.question, ok);
  }

  @override
  Widget build(BuildContext context) {
    final state = widget.state;
    final c = ChemColors.of(state.isDark);

    // Level 2: Focused Chapter Quiz Arena
    if (state.practiceChapterId != null) {
      final ch = ChemistryRepository.chapters.firstWhere(
        (e) => e.id == state.practiceChapterId,
      );
      final items = ChemistryRepository.quizzesFor(ch.id, state.quizType);
      final q = items[_qIdx % items.length];

      return ListView(
        padding: const EdgeInsets.fromLTRB(18, 4, 18, 108),
        children: [
          Align(
            alignment: Alignment.centerLeft,
            child: InkWell(
              onTap: () {
                _resetQuestion();
                state.openPracticeChapter(null);
              },
              borderRadius: BorderRadius.circular(99),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 7,
                ),
                decoration: BoxDecoration(
                  color: c.surface,
                  borderRadius: BorderRadius.circular(99),
                  border: Border.all(color: c.border),
                ),
                child: Text(
                  '← လေ့ကျင့်ခန်း အခန်းစာရင်းသို့',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: c.primary,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            'Ch 0${ch.id}: ${ch.enTitle}',
            style: TextStyle(
              fontSize: 15.5,
              fontWeight: FontWeight.w900,
              color: c.ink,
            ),
          ),
          const SizedBox(height: 10),

          // 3-Mode Segmented Control
          Container(
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              color: c.surface2,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Row(
              children: [
                _ModeBtn(
                  label: 'True / False',
                  active: state.quizType == 'tf',
                  colors: c,
                  onTap: () {
                    _qIdx = 0;
                    _resetQuestion();
                    state.setQuizType('tf');
                  },
                ),
                _ModeBtn(
                  label: 'Multiple Choice',
                  active: state.quizType == 'mc',
                  colors: c,
                  onTap: () {
                    _qIdx = 0;
                    _resetQuestion();
                    state.setQuizType('mc');
                  },
                ),
                _ModeBtn(
                  label: 'ကွက်လပ်ဖြည့်',
                  active: state.quizType == 'fill',
                  colors: c,
                  onTap: () {
                    _qIdx = 0;
                    _resetQuestion();
                    state.setQuizType('fill');
                  },
                ),
              ],
            ),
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
                Text(
                  'QUESTION ${(_qIdx % items.length) + 1} / ${items.length}',
                  style: TextStyle(
                    fontSize: 10.5,
                    fontWeight: FontWeight.w800,
                    color: c.primary,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  q.question,
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w800,
                    height: 1.6,
                    color: c.ink,
                  ),
                ),
                const SizedBox(height: 16),

                if (q.type == 'tf') ...[
                  _OptionTile(
                    keyLabel: 'T',
                    text: 'True (မှန်)',
                    isCorrect: _selectedAnswer != null && q.answer == 'true',
                    isWrong: _selectedAnswer == 'true' && q.answer != 'true',
                    colors: c,
                    onTap: () => _submitAnswer(q, 'true'),
                  ),
                  _OptionTile(
                    keyLabel: 'F',
                    text: 'False (မှား)',
                    isCorrect: _selectedAnswer != null && q.answer == 'false',
                    isWrong: _selectedAnswer == 'false' && q.answer != 'false',
                    colors: c,
                    onTap: () => _submitAnswer(q, 'false'),
                  ),
                ] else if (q.type == 'mc') ...[
                  ...List.generate(q.options.length, (i) {
                    final idxStr = '$i';
                    return _OptionTile(
                      keyLabel: String.fromCharCode(65 + i),
                      text: q.options[i],
                      isCorrect: _selectedAnswer != null && q.answer == idxStr,
                      isWrong: _selectedAnswer == idxStr && q.answer != idxStr,
                      colors: c,
                      onTap: () => _submitAnswer(q, idxStr),
                    );
                  }),
                ] else ...[
                  TextField(
                    controller: _fillCtrl,
                    style: TextStyle(color: c.ink, fontWeight: FontWeight.w700),
                    decoration: InputDecoration(
                      hintText: 'အဖြေရိုက်ထည့်ပါ...',
                      hintStyle: TextStyle(color: c.ink3),
                      filled: true,
                      fillColor: c.surface2,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                        borderSide: BorderSide(color: c.border),
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton(
                      style: FilledButton.styleFrom(
                        backgroundColor: c.primary,
                        foregroundColor: c.primaryFg,
                        padding: const EdgeInsets.symmetric(vertical: 13),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      onPressed: () => _submitAnswer(q, _fillCtrl.text),
                      child: const Text(
                        'အဖြေစစ်မည်',
                        style: TextStyle(fontWeight: FontWeight.w800),
                      ),
                    ),
                  ),
                ],

                if (_selectedAnswer != null) ...[
                  const SizedBox(height: 12),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: (_wasCorrect ?? false) ? c.okSoft : c.errSoft,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          (_wasCorrect ?? false)
                              ? 'မှန်ကန်ပါသည် ✓'
                              : 'ပြန်လည်လေ့လာရန်',
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w900,
                            color: (_wasCorrect ?? false) ? c.ok : c.err,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          q.explanation,
                          style: TextStyle(
                            fontSize: 12.5,
                            height: 1.55,
                            color: c.ink,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 10),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton(
                      style: FilledButton.styleFrom(
                        backgroundColor: c.primary,
                        foregroundColor: c.primaryFg,
                        padding: const EdgeInsets.symmetric(vertical: 13),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      onPressed: () {
                        setState(() => _qIdx += 1);
                        _resetQuestion();
                      },
                      child: const Text(
                        'နောက်တစ်ပုဒ် →',
                        style: TextStyle(fontWeight: FontWeight.w800),
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      );
    }

    // Level 1: Mastery Stats + Chapter Practice Cards
    return ListView(
      padding: const EdgeInsets.fromLTRB(18, 4, 18, 108),
      children: [
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: c.surface,
            borderRadius: BorderRadius.circular(22),
            border: Border.all(color: c.border),
          ),
          child: Row(
            children: [
              Expanded(
                child: _StatCol(
                  val: '${state.solvedCount}',
                  lbl: 'ဖြေပြီးပုစ္ဆာ',
                  valColor: c.primary,
                  lblColor: c.ink3,
                ),
              ),
              Expanded(
                child: _StatCol(
                  val: '${state.accuracyPercent}%',
                  lbl: 'မှန်ကန်နှုန်း',
                  valColor: c.ochre,
                  lblColor: c.ink3,
                ),
              ),
              Expanded(
                child: _StatCol(
                  val: '8',
                  lbl: 'အခန်းစုံ',
                  valColor: c.primary,
                  lblColor: c.ink3,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        Text(
          'Chapter အလိုက် လေ့ကျင့်ခန်းရွေးပါ',
          style: TextStyle(
            fontSize: 12.5,
            fontWeight: FontWeight.w800,
            color: c.ink2,
          ),
        ),
        const SizedBox(height: 10),
        ...ChemistryRepository.chapters.map((ch) {
          return InkWell(
            onTap: () {
              _qIdx = 0;
              _resetQuestion();
              state.openPracticeChapter(ch.id);
            },
            borderRadius: BorderRadius.circular(20),
            child: Container(
              margin: const EdgeInsets.only(bottom: 10),
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: c.surface,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: c.border),
              ),
              child: Row(
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: c.primarySoft,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'CH',
                          style: TextStyle(
                            fontSize: 9,
                            fontWeight: FontWeight.w700,
                            color: c.primary,
                          ),
                        ),
                        Text(
                          '0${ch.id}',
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w900,
                            color: c.primary,
                            height: 1.0,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          ch.enTitle,
                          style: TextStyle(
                            fontSize: 13.5,
                            fontWeight: FontWeight.w800,
                            color: c.ink,
                          ),
                        ),
                        const SizedBox(height: 5),
                        Wrap(
                          spacing: 5,
                          children: ['T/F', 'MC', 'ကွက်လပ်ဖြည့်']
                              .map(
                                (t) => Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 7,
                                    vertical: 2,
                                  ),
                                  decoration: BoxDecoration(
                                    color: c.surface2,
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                  child: Text(
                                    t,
                                    style: TextStyle(
                                      fontSize: 10,
                                      fontWeight: FontWeight.w700,
                                      color: c.ink2,
                                    ),
                                  ),
                                ),
                              )
                              .toList(),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 7,
                    ),
                    decoration: BoxDecoration(
                      color: c.primary,
                      borderRadius: BorderRadius.circular(99),
                    ),
                    child: Text(
                      'ဖြေမည်',
                      style: TextStyle(
                        fontSize: 11.5,
                        fontWeight: FontWeight.w800,
                        color: c.primaryFg,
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
}

class _StatCol extends StatelessWidget {
  final String val;
  final String lbl;
  final Color valColor;
  final Color lblColor;

  const _StatCol({
    required this.val,
    required this.lbl,
    required this.valColor,
    required this.lblColor,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          val,
          style: TextStyle(
            fontSize: 19,
            fontWeight: FontWeight.w900,
            color: valColor,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          lbl,
          style: TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w700,
            color: lblColor,
          ),
        ),
      ],
    );
  }
}

class _ModeBtn extends StatelessWidget {
  final String label;
  final bool active;
  final ChemColors colors;
  final VoidCallback onTap;

  const _ModeBtn({
    required this.label,
    required this.active,
    required this.colors,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(10),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 8),
          decoration: BoxDecoration(
            color: active ? colors.surface : Colors.transparent,
            borderRadius: BorderRadius.circular(10),
          ),
          alignment: Alignment.center,
          child: Text(
            label,
            style: TextStyle(
              fontSize: 11.5,
              fontWeight: FontWeight.w800,
              color: active ? colors.primary : colors.ink2,
            ),
          ),
        ),
      ),
    );
  }
}

class _OptionTile extends StatelessWidget {
  final String keyLabel;
  final String text;
  final bool isCorrect;
  final bool isWrong;
  final ChemColors colors;
  final VoidCallback onTap;

  const _OptionTile({
    required this.keyLabel,
    required this.text,
    required this.isCorrect,
    required this.isWrong,
    required this.colors,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final bg = isCorrect
        ? colors.okSoft
        : isWrong
        ? colors.errSoft
        : colors.surface;
    final border = isCorrect
        ? colors.ok
        : isWrong
        ? colors.err
        : colors.border;
    final fg = isCorrect
        ? colors.ok
        : isWrong
        ? colors.err
        : colors.ink;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Container(
        margin: const EdgeInsets.only(bottom: 9),
        padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 13),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: border),
        ),
        child: Row(
          children: [
            Container(
              width: 26,
              height: 26,
              decoration: BoxDecoration(
                color: colors.surface2,
                borderRadius: BorderRadius.circular(7),
              ),
              alignment: Alignment.center,
              child: Text(
                keyLabel,
                style: TextStyle(
                  fontSize: 11.5,
                  fontWeight: FontWeight.w800,
                  color: colors.primary,
                ),
              ),
            ),
            const SizedBox(width: 11),
            Expanded(
              child: Text(
                text,
                style: TextStyle(
                  fontSize: 13.5,
                  fontWeight: FontWeight.w700,
                  color: fg,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
