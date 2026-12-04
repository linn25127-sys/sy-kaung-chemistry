import 'package:material_ui/material_ui.dart';

import '../services/chem_native_service.dart';

class ChemState extends ChangeNotifier {
  bool isDark = false;
  int tabIndex = 0; // 0=Lessons, 1=Practice, 2=Periodic 118, 3=Tools/Saved
  int prevTabIndex = 0;

  // 3-Level Lessons Navigation
  String branchFilter = 'all';
  int? selectedChapterId;
  int? selectedConceptIndex;
  double readerFontSize = 14.0;

  // Practice Hub Navigation
  int? practiceChapterId;
  String quizType = 'tf';
  int solvedCount = 0;
  int correctCount = 0;

  // Periodic Table 118
  String ptCategory = 'all';
  String ptQuery = '';
  double ptTileSize = 44.0;

  // Molar Mass Calculator
  String molarFormula = 'H2SO4';

  // Persisted Progress
  final Set<String> completedConcepts = {'1.1'};
  final Set<String> savedConcepts = {'1.1', '5.1'};
  final List<String> mistakeQuestions = [];

  ChemState() {
    _load();
  }

  Future<void> _load() async {
    final data = await ChemNativeService.loadState();
    if (data != null) {
      if (data['isDark'] is bool) isDark = data['isDark'] as bool;
      if (data['solvedCount'] is int) solvedCount = data['solvedCount'] as int;
      if (data['correctCount'] is int) {
        correctCount = data['correctCount'] as int;
      }
      if (data['completedConcepts'] is List) {
        completedConcepts
          ..clear()
          ..addAll(
            (data['completedConcepts'] as List).map((e) => e.toString()),
          );
      }
      if (data['savedConcepts'] is List) {
        savedConcepts
          ..clear()
          ..addAll((data['savedConcepts'] as List).map((e) => e.toString()));
      }
    }
    notifyListeners();
  }

  void _persist() {
    ChemNativeService.saveState({
      'isDark': isDark,
      'solvedCount': solvedCount,
      'correctCount': correctCount,
      'completedConcepts': completedConcepts.toList(),
      'savedConcepts': savedConcepts.toList(),
    });
  }

  int get accuracyPercent =>
      solvedCount == 0 ? 86 : ((correctCount / solvedCount) * 100).round();

  void toggleTheme() {
    isDark = !isDark;
    _persist();
    notifyListeners();
  }

  void setTab(int idx) {
    if (tabIndex == idx) return;
    prevTabIndex = tabIndex;
    tabIndex = idx;
    notifyListeners();
  }

  void setBranchFilter(String branch) {
    branchFilter = branch;
    notifyListeners();
  }

  void openChapter(int? id) {
    selectedChapterId = id;
    selectedConceptIndex = null;
    notifyListeners();
  }

  void openConcept(int chapterId, int conceptIndex) {
    selectedChapterId = chapterId;
    selectedConceptIndex = conceptIndex;
    tabIndex = 0;
    notifyListeners();
  }

  void closeConcept() {
    selectedConceptIndex = null;
    notifyListeners();
  }

  void adjustFontSize(double delta) {
    readerFontSize = (readerFontSize + delta).clamp(12.0, 19.0);
    notifyListeners();
  }

  void toggleConceptDone(String code) {
    if (completedConcepts.contains(code)) {
      completedConcepts.remove(code);
    } else {
      completedConcepts.add(code);
    }
    _persist();
    notifyListeners();
  }

  void toggleConceptSaved(String code) {
    if (savedConcepts.contains(code)) {
      savedConcepts.remove(code);
    } else {
      savedConcepts.add(code);
    }
    _persist();
    notifyListeners();
  }

  void openPracticeChapter(int? chapterId) {
    practiceChapterId = chapterId;
    notifyListeners();
  }

  void setQuizType(String type) {
    quizType = type;
    notifyListeners();
  }

  void recordAnswer(String question, bool isCorrect) {
    solvedCount += 1;
    if (isCorrect) {
      correctCount += 1;
    } else if (!mistakeQuestions.contains(question)) {
      mistakeQuestions.add(question);
    }
    _persist();
    notifyListeners();
  }

  void setPtCategory(String cat) {
    ptCategory = cat;
    notifyListeners();
  }

  void setPtQuery(String q) {
    ptQuery = q;
    notifyListeners();
  }

  void zoomPeriodic(double delta) {
    ptTileSize = (ptTileSize + delta).clamp(34.0, 58.0);
    notifyListeners();
  }

  void setMolarFormula(String f) {
    molarFormula = f;
    notifyListeners();
  }
}
