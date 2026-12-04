import 'dart:math' as math;
import 'dart:ui';

import 'package:material_ui/material_ui.dart';

import '../data/chemistry_repository.dart';
import '../theme/chem_theme.dart';
import 'chem_painters.dart';

/// Full-Screen Continuous Movie-Style Concept Animation Player (0:20 loop + scrubber + speed).
Future<void> showConceptMoviePlayer({
  required BuildContext context,
  required String title,
}) async {
  await Navigator.of(context).push(
    PageRouteBuilder<void>(
      opaque: true,
      transitionDuration: const Duration(milliseconds: 240),
      pageBuilder: (_, _, _) => _ConceptMoviePage(title: title),
      transitionsBuilder: (_, anim, _, child) {
        return FadeTransition(opacity: anim, child: child);
      },
    ),
  );
}

class _ConceptMoviePage extends StatefulWidget {
  final String title;

  const _ConceptMoviePage({required this.title});

  @override
  State<_ConceptMoviePage> createState() => _ConceptMoviePageState();
}

class _ConceptMoviePageState extends State<_ConceptMoviePage>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;
  bool _playing = true;
  double _speed = 1.0;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 20),
    )..repeat();
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  void _togglePlay() {
    setState(() {
      _playing = !_playing;
      if (_playing) {
        _ctrl.repeat();
      } else {
        _ctrl.stop();
      }
    });
  }

  void _cycleSpeed() {
    setState(() {
      _speed = _speed == 1.0
          ? 1.5
          : _speed == 1.5
          ? 0.75
          : 1.0;
      _ctrl.duration = Duration(milliseconds: (20000 / _speed).round());
      if (_playing) _ctrl.repeat();
    });
  }

  String _subtitleFor(double p) {
    if (p < 0.25) {
      return 'Scene 1 — Sodium (Na: 2,8,1) နှင့် Chlorine (Cl: 2,8,7) အက်တမ် ၂ ခု တဖြည်းဖြည်း နီးကပ်လာကြသည်။';
    }
    if (p < 0.52) {
      return 'Scene 2 — Sodium ၏ အပြင်ဆုံး 3s¹ အီလက်ထရွန် ၁ လုံးသည် Chlorine ပတ်လမ်းသို့ ချောမွေ့စွာ ကူးပြောင်းသွားသည်။';
    }
    if (p < 0.76) {
      return 'Scene 3 — Na⁺ နှင့် Cl⁻ အိုင်းယွန်းများ ဆန့်ကျင်ဘက်လျှပ်စစ်ဆွဲအားဖြင့် တင်းကျပ်စွာ ပေါင်းစပ်သွားသည်။';
    }
    return 'Scene 4 — Na⁺ နှင့် Cl⁻ အိုင်းယွန်းများ တစ်လှည့်စီစီတန်းကာ 3D NaCl Crystal Lattice ဖြစ်ပေါ်လာသည်။';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0E131B),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(18, 12, 18, 22),
          child: AnimatedBuilder(
            animation: _ctrl,
            builder: (context, _) {
              final p = _ctrl.value;
              final sec = (p * 20).floor().toString().padLeft(2, '0');
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'CONTINUOUS CONCEPT MOVIE',
                              style: TextStyle(
                                fontSize: 10.5,
                                fontWeight: FontWeight.w800,
                                letterSpacing: 0.7,
                                color: Color(0xFF7CA6E8),
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              widget.title,
                              style: const TextStyle(
                                fontSize: 15.5,
                                fontWeight: FontWeight.w800,
                                color: Color(0xFFEEF2F7),
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 10),
                      InkWell(
                        onTap: () => Navigator.of(context).pop(),
                        borderRadius: BorderRadius.circular(99),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 13,
                            vertical: 7,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFF171F2C),
                            borderRadius: BorderRadius.circular(99),
                            border: Border.all(color: const Color(0xFF2A3548)),
                          ),
                          child: const Text(
                            '✕ ပိတ်မည်',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                              color: Color(0xFFEEF2F7),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  Expanded(
                    child: Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: const Color(0xFF141B26),
                        borderRadius: BorderRadius.circular(24),
                        border: Border.all(color: const Color(0xFF242E40)),
                      ),
                      child: CustomPaint(
                        painter: IonicMoviePainter(progress: p),
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),
                  Container(
                    width: double.infinity,
                    constraints: const BoxConstraints(minHeight: 76),
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: const Color(0xFF171F2C),
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(color: const Color(0xFF253042)),
                    ),
                    child: Text(
                      _subtitleFor(p),
                      style: const TextStyle(
                        fontSize: 13.5,
                        height: 1.65,
                        color: Color(0xFFE2E8F0),
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  SliderTheme(
                    data: SliderTheme.of(context).copyWith(
                      activeTrackColor: const Color(0xFF7CA6E8),
                      inactiveTrackColor: const Color(0xFF253042),
                      thumbColor: const Color(0xFF7CA6E8),
                    ),
                    child: Slider(
                      value: p,
                      onChanged: (v) {
                        _ctrl.value = v;
                      },
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        '0:$sec / 0:20',
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF9AA7BA),
                        ),
                      ),
                      FilledButton(
                        style: FilledButton.styleFrom(
                          backgroundColor: const Color(0xFF7CA6E8),
                          foregroundColor: const Color(0xFF0E131B),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 24,
                            vertical: 11,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(99),
                          ),
                        ),
                        onPressed: _togglePlay,
                        child: Text(
                          _playing ? 'Pause' : 'Play',
                          style: const TextStyle(fontWeight: FontWeight.w800),
                        ),
                      ),
                      InkWell(
                        onTap: _cycleSpeed,
                        borderRadius: BorderRadius.circular(99),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 13,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFF171F2C),
                            borderRadius: BorderRadius.circular(99),
                            border: Border.all(color: const Color(0xFF2A3548)),
                          ),
                          child: Text(
                            '${_speed}×',
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                              color: Color(0xFFEEF2F7),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

/// Blurred Custom Exit Dialog matching SY Kaung Chemistry's 60-30-10 theme.
Future<bool> showChemExitDialog({
  required BuildContext context,
  required bool isDark,
}) async {
  final c = ChemColors.of(isDark);
  final res = await showGeneralDialog<bool>(
    context: context,
    barrierDismissible: true,
    barrierLabel: 'Exit SY Kaung Chemistry',
    barrierColor: Colors.black.withValues(alpha: 0.45),
    transitionDuration: const Duration(milliseconds: 200),
    pageBuilder: (ctx, _, _) {
      return BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 28),
            child: Material(
              color: Colors.transparent,
              child: Container(
                constraints: const BoxConstraints(maxWidth: 360),
                padding: const EdgeInsets.fromLTRB(22, 24, 22, 20),
                decoration: BoxDecoration(
                  color: c.surface,
                  borderRadius: BorderRadius.circular(28),
                  border: Border.all(color: c.borderStrong),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 56,
                      height: 56,
                      decoration: BoxDecoration(
                        color: c.primarySoft,
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: Icon(
                        Icons.science_rounded,
                        color: c.primary,
                        size: 28,
                      ),
                    ),
                    const SizedBox(height: 15),
                    Text(
                      'SY Kaung Chemistry မှ ထွက်မလား?',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 17.5,
                        fontWeight: FontWeight.w900,
                        color: c.ink,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'သင်၏ ဖတ်ပြီးသား Concept များနှင့် သိမ်းဆည်းထားသော မှတ်စုများကို သိမ်းပြီးဖြစ်ပါသည်။',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 13,
                        height: 1.5,
                        color: c.ink2,
                      ),
                    ),
                    const SizedBox(height: 20),
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton(
                            style: OutlinedButton.styleFrom(
                              foregroundColor: c.ink,
                              side: BorderSide(color: c.borderStrong),
                              padding: const EdgeInsets.symmetric(vertical: 13),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(14),
                              ),
                            ),
                            onPressed: () => Navigator.of(ctx).pop(false),
                            child: const Text(
                              'ဆက်လေ့လာမည်',
                              style: TextStyle(fontWeight: FontWeight.w700),
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: FilledButton(
                            style: FilledButton.styleFrom(
                              backgroundColor: c.primary,
                              foregroundColor: c.primaryFg,
                              padding: const EdgeInsets.symmetric(vertical: 13),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(14),
                              ),
                            ),
                            onPressed: () => Navigator.of(ctx).pop(true),
                            child: const Text(
                              'ထွက်မည်',
                              style: TextStyle(fontWeight: FontWeight.w700),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      );
    },
  );
  return res ?? false;
}

/// Element Detail Bottom Sheet with Animated Bohr Electron Shell Model.
Future<void> showElementBohrSheet({
  required BuildContext context,
  required ElementInfo element,
  required bool isDark,
}) async {
  await showModalBottomSheet<void>(
    context: context,
    backgroundColor: Colors.transparent,
    builder: (ctx) => _ElementBohrSheetBody(element: element, isDark: isDark),
  );
}

class _ElementBohrSheetBody extends StatefulWidget {
  final ElementInfo element;
  final bool isDark;

  const _ElementBohrSheetBody({required this.element, required this.isDark});

  @override
  State<_ElementBohrSheetBody> createState() => _ElementBohrSheetBodyState();
}

class _ElementBohrSheetBodyState extends State<_ElementBohrSheetBody>
    with SingleTickerProviderStateMixin {
  late final AnimationController _spin;

  @override
  void initState() {
    super.initState();
    _spin = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 6),
    )..repeat();
  }

  @override
  void dispose() {
    _spin.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = ChemColors.of(widget.isDark);
    final el = widget.element;
    final posLabel = el.row > 7
        ? (el.row == 8 ? 'Lanthanide (Period 6)' : 'Actinide (Period 7)')
        : 'Period ${el.row} • Group ${el.col}';

    return Container(
      margin: const EdgeInsets.fromLTRB(12, 0, 12, 12),
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
      decoration: BoxDecoration(
        color: c.surface,
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: c.borderStrong),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Container(
                width: 78,
                height: 78,
                decoration: BoxDecoration(
                  color: c.surface2,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: AnimatedBuilder(
                  animation: _spin,
                  builder: (_, _) => CustomPaint(
                    painter: BohrAtomPainter(
                      shells: el.shells,
                      angle: _spin.value * math.pi * 2,
                      primaryColor: c.primary,
                      valenceColor: c.ochre,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      el.familyLabel.toUpperCase(),
                      style: TextStyle(
                        fontSize: 10.5,
                        fontWeight: FontWeight.w800,
                        color: c.primary,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '${el.number} • ${el.symbol}',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w900,
                        color: c.ink,
                      ),
                    ),
                    Text(
                      posLabel,
                      style: TextStyle(fontSize: 12.5, color: c.ink2),
                    ),
                  ],
                ),
              ),
              IconButton(
                onPressed: () => Navigator.of(context).pop(),
                icon: Icon(Icons.close_rounded, color: c.ink2),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: c.surface2,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'ELECTRON SHELLS',
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w800,
                          color: c.ink3,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        el.shells.join(', '),
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w800,
                          color: c.primary,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: c.surface2,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'VALENCE ELECTRONS',
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w800,
                          color: c.ink3,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        '${el.shells.last} e⁻',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w800,
                          color: c.ochre,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
