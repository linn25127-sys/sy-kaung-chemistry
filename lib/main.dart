import 'package:material_ui/material_ui.dart';

import 'screens/lessons_screen.dart';
import 'screens/periodic_screen.dart';
import 'screens/practice_screen.dart';
import 'screens/tools_saved_screen.dart';
import 'services/chem_native_service.dart';
import 'state/chem_state.dart';
import 'theme/chem_theme.dart';
import 'widgets/chem_modals.dart';
import 'widgets/morph_dock.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const SyKaungChemistryApp());
}

class SyKaungChemistryApp extends StatefulWidget {
  const SyKaungChemistryApp({super.key});

  @override
  State<SyKaungChemistryApp> createState() => _SyKaungChemistryAppState();
}

class _SyKaungChemistryAppState extends State<SyKaungChemistryApp> {
  final ChemState _state = ChemState();

  @override
  void dispose() {
    _state.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _state,
      builder: (context, _) {
        return MaterialApp(
          title: 'SY Kaung Chemistry',
          debugShowCheckedModeBanner: false,
          theme: ChemTheme.build(_state.isDark),
          home: _SyKaungShell(state: _state),
        );
      },
    );
  }
}

class _SyKaungShell extends StatelessWidget {
  final ChemState state;

  const _SyKaungShell({required this.state});

  Widget _buildActiveTab() {
    switch (state.tabIndex) {
      case 0:
        return LessonsScreen(key: const ValueKey('tab_0'), state: state);
      case 1:
        return PracticeScreen(key: const ValueKey('tab_1'), state: state);
      case 2:
        return PeriodicScreen(key: const ValueKey('tab_2'), state: state);
      default:
        return ToolsSavedScreen(key: const ValueKey('tab_3'), state: state);
    }
  }

  @override
  Widget build(BuildContext context) {
    final c = ChemColors.of(state.isDark);
    final movingRight = state.tabIndex >= state.prevTabIndex;

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) async {
        if (didPop) return;
        // Step back cleanly inside Lessons / Practice before showing Exit Dialog
        if (state.tabIndex == 0 && state.selectedConceptIndex != null) {
          state.closeConcept();
          return;
        }
        if (state.tabIndex == 0 && state.selectedChapterId != null) {
          state.openChapter(null);
          return;
        }
        if (state.tabIndex == 1 && state.practiceChapterId != null) {
          state.openPracticeChapter(null);
          return;
        }
        if (state.tabIndex != 0) {
          state.setTab(0);
          return;
        }
        final exit = await showChemExitDialog(
          context: context,
          isDark: state.isDark,
        );
        if (exit) {
          await ChemNativeService.exitApp();
        }
      },
      child: Scaffold(
        backgroundColor: c.bg,
        body: SafeArea(
          bottom: false,
          child: Stack(
            children: [
              Column(
                children: [
                  // Editorial App Bar
                  Padding(
                    padding: const EdgeInsets.fromLTRB(18, 10, 18, 10),
                    child: Row(
                      children: [
                        Container(
                          width: 38,
                          height: 38,
                          decoration: BoxDecoration(
                            color: c.primary,
                            borderRadius: BorderRadius.circular(12),
                            boxShadow: [
                              BoxShadow(
                                color: c.primary.withValues(alpha: 0.25),
                                blurRadius: 12,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          child: Icon(
                            Icons.science_rounded,
                            color: c.primaryFg,
                            size: 20,
                          ),
                        ),
                        const SizedBox(width: 11),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'SY Kaung Chemistry',
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w900,
                                  color: c.ink,
                                  letterSpacing: -0.35,
                                ),
                              ),
                              Text(
                                'Grade 12 • Myanmar Curriculum',
                                style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w600,
                                  color: c.ink3,
                                ),
                              ),
                            ],
                          ),
                        ),
                        InkWell(
                          onTap: state.toggleTheme,
                          borderRadius: BorderRadius.circular(99),
                          child: Container(
                            width: 38,
                            height: 38,
                            decoration: BoxDecoration(
                              color: c.surface,
                              shape: BoxShape.circle,
                              border: Border.all(color: c.border),
                            ),
                            child: Icon(
                              state.isDark
                                  ? Icons.light_mode_rounded
                                  : Icons.dark_mode_rounded,
                              size: 19,
                              color: c.primary,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Directional AnimatedSwitcher Content
                  Expanded(
                    child: AnimatedSwitcher(
                      duration: const Duration(milliseconds: 260),
                      switchInCurve: Curves.easeOutCubic,
                      switchOutCurve: Curves.easeInCubic,
                      transitionBuilder: (child, anim) {
                        final offset = Tween<Offset>(
                          begin: Offset(movingRight ? 0.08 : -0.08, 0),
                          end: Offset.zero,
                        ).animate(anim);
                        return FadeTransition(
                          opacity: anim,
                          child: SlideTransition(
                            position: offset,
                            child: child,
                          ),
                        );
                      },
                      child: _buildActiveTab(),
                    ),
                  ),
                ],
              ),

              // Floating 4-Tab Expanding Morph Dock
              Positioned(
                left: 0,
                right: 0,
                bottom: 0,
                child: SafeArea(
                  top: false,
                  child: ExpandingMorphDock(
                    currentIndex: state.tabIndex,
                    onSelect: state.setTab,
                    colors: c,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
