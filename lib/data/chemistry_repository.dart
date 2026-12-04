/// Admin-APK-ready data models for SY Kaung Chemistry (Grade 12 Myanmar).
/// Every chapter, concept, note, flashcard, animation ID, and quiz question
/// maps 1-to-1 to a lightweight Firebase Firestore/RTDB JSON document.

class ConceptModel {
  final String code;
  final int readMinutes;
  final String title;
  final String mmTitle;
  final String equation;
  final String note;
  final String flashFront;
  final String flashBack;
  final String animationId; // Future: can also hold Admin HTML5 payload

  const ConceptModel({
    required this.code,
    required this.readMinutes,
    required this.title,
    required this.mmTitle,
    required this.equation,
    required this.note,
    required this.flashFront,
    required this.flashBack,
    this.animationId = 'ionic_movie',
  });
}

class ChapterModel {
  final int id;
  final String branch; // physical, inorganic, organic
  final int totalMinutes;
  final String enTitle;
  final String mmTitle;
  final List<ConceptModel> concepts;

  const ChapterModel({
    required this.id,
    required this.branch,
    required this.totalMinutes,
    required this.enTitle,
    required this.mmTitle,
    required this.concepts,
  });
}

class QuizItem {
  final int chapterId;
  final String type; // tf, mc, fill
  final String question;
  final List<String> options;
  final String answer; // 'true'/'false', option index string, or text
  final String explanation;

  const QuizItem({
    required this.chapterId,
    required this.type,
    required this.question,
    this.options = const [],
    required this.answer,
    required this.explanation,
  });
}

class ElementInfo {
  final int number;
  final String symbol;
  final int row; // 1..7, 8=Lanthanide, 9=Actinide
  final int col; // 1..18
  final String family; // alkali, trans, nonmetal, noble, lanth
  final String familyLabel;
  final List<int> shells;

  const ElementInfo({
    required this.number,
    required this.symbol,
    required this.row,
    required this.col,
    required this.family,
    required this.familyLabel,
    required this.shells,
  });
}

class ChemistryRepository {
  static const List<ChapterModel> chapters = [
    ChapterModel(
      id: 1,
      branch: 'physical',
      totalMinutes: 18,
      enTitle: 'Chemical Bonding & Forces',
      mmTitle: 'ဓာတုစည်းနှောင်မှုများ',
      concepts: [
        ConceptModel(
          code: '1.1',
          readMinutes: 5,
          title: 'Ionic Bonding & Electron Transfer',
          mmTitle: 'အိုင်းယွန်းနစ် စည်းနှောင်မှု',
          equation: 'Na (2,8,1) + Cl (2,8,7) → Na⁺ (2,8) + Cl⁻ (2,8,8)',
          note: 'သတ္တု (Metal) မှ အပြင်ဆုံးအီလက်ထရွန်ကို စွန့်လွှတ်ပြီး သတ္တုမဟုတ် (Non-metal) က လက်ခံရာမှ Cation နှင့် Anion များ ဖြစ်ပေါ်လာသည်။ ထိုအိုင်းယွန်းများ ဆန့်ကျင်ဘက်လျှပ်စစ်ဆွဲအားဖြင့် စီတန်းပေါင်းစပ်ကာ 3D Ionic Crystal Lattice ဖြစ်ပေါ်လာသည်။',
          flashFront: 'Ionic Bond ဘာကြောင့် အရည်ပျော်မှတ်မြင့်သလဲ?',
          flashBack: 'Na⁺ နှင့် Cl⁻ ကြားရှိ Electrostatic attraction အား အလွန်ပြင်းထန်သောကြောင့် ဖြစ်သည်။',
        ),
        ConceptModel(
          code: '1.2',
          readMinutes: 4,
          title: 'Covalent Bonding & Polarity',
          mmTitle: 'ကိုဗေးလင့် စည်းနှောင်မှု',
          equation: 'H• + •Cl → H—Cl   (Polar Covalent)',
          note: 'သတ္တုမဟုတ် အက်တမ် ၂ ခုကြား အီလက်ထရွန်အစုံ မျှဝေသုံးစွဲရာမှ Covalent bond ဖြစ်ပေါ်သည်။ Electronegativity ကွာခြားချက် 0.4 မှ 1.7 အတွင်းရှိလျှင် Polar covalent bond ဖြစ်သည်။',
          flashFront: 'Polar Covalent Bond ဘယ်အချိန်ဖြစ်သလဲ?',
          flashBack: 'Electronegativity ကွာခြားချက် 0.4 မှ 1.7 အတွင်းရှိသောအခါ ဖြစ်သည်။',
        ),
        ConceptModel(
          code: '1.3',
          readMinutes: 5,
          title: 'VSEPR Theory & Molecular Shapes',
          mmTitle: 'မော်လီကျူး ပုံသဏ္ဌာန်နှင့် ထောင့်များ',
          equation: 'CH₄ (109.5°) > NH₃ (107.0°) > H₂O (104.5°)',
          note: 'Central atom ပေါ်တွင် Lone pair များလာလေ တွန်းကန်အား ပိုပြင်းလာပြီး Bond angle တဖြည်းဖြည်း ကျဉ်းသွားသည်။',
          flashFront: 'H₂O ထောင့်က NH₃ ထက် ဘာကြောင့်ကျဉ်းသလဲ?',
          flashBack: 'H₂O တွင် Lone pair ၂ စုံရှိပြီး NH₃ တွင် ၁ စုံသာရှိသောကြောင့် ဖြစ်သည်။',
        ),
        ConceptModel(
          code: '1.4',
          readMinutes: 4,
          title: 'Intermolecular Forces & H-Bonding',
          mmTitle: 'မော်လီကျူးကြား ဆွဲအားများ',
          equation: 'H-Bonding > Dipole-Dipole > London Force',
          note: 'Hydrogen bonding သည် H အက်တမ်နှင့် F, O, N တို့ကြား ဖြစ်ပေါ်သော အားအပြင်းဆုံး Intermolecular force ဖြစ်သည်။',
          flashFront: 'Intermolecular forces ထဲတွင် အားအပြင်းဆုံး?',
          flashBack: 'Hydrogen bonding ဖြစ်သည်။',
        ),
      ],
    ),
    ChapterModel(
      id: 2,
      branch: 'physical',
      totalMinutes: 14,
      enTitle: 'Energy Changes (ΔH)',
      mmTitle: 'စွမ်းအင်ပြောင်းလဲမှုများ',
      concepts: [
        ConceptModel(
          code: '2.1',
          readMinutes: 5,
          title: 'Exothermic & Endothermic',
          mmTitle: 'အပူထုတ်နှင့် အပူစုပ် ဓာတ်ပြုမှု',
          equation: 'ΔH° = ΣΔH°f(products) − ΣΔH°f(reactants)',
          note: 'Exothermic reaction တွင် အပူထုတ်လွှတ်သဖြင့် ΔH < 0 ဖြစ်ပြီး Endothermic တွင် အပူစုပ်ယူသဖြင့် ΔH > 0 ဖြစ်သည်။',
          flashFront: 'Bond breaking သည် Endo လား Exo လား?',
          flashBack: 'Endothermic (+) ဖြစ်သည် — စွမ်းအင်စုပ်ယူရသည်။',
        ),
        ConceptModel(
          code: '2.2',
          readMinutes: 5,
          title: 'Hess\'s Law & Enthalpy Cycles',
          mmTitle: 'ဟက်စ်နိယာမနှင့် စွမ်းအင်စက်ဝန်း',
          equation: 'ΔH₁ = ΔH₂ + ΔH₃',
          note: 'ဓာတ်ပြုမှုတစ်ခု၏ စုစုပေါင်း Enthalpy ပြောင်းလဲမှုသည် လမ်းကြောင်းပေါ် မမူတည်ဘဲ အစနှင့်အဆုံး အခြေအနေပေါ်တွင်သာ မူတည်သည်။',
          flashFront: 'Hess\'s Law ၏ အဓိကအချက်?',
          flashBack: 'ΔH သည် reaction pathway ပေါ် မမူတည်ပါ။',
        ),
      ],
    ),
    ChapterModel(
      id: 3,
      branch: 'physical',
      totalMinutes: 12,
      enTitle: 'Chemical Kinetics',
      mmTitle: 'ဓာတုဓာတ်ပြုနှုန်း',
      concepts: [
        ConceptModel(
          code: '3.1',
          readMinutes: 5,
          title: 'Collision Theory & Activation Energy',
          mmTitle: 'ထိတိုက်မှုသီအိုရီ',
          equation: 'Rate = −Δ[R]/Δt = +Δ[P]/Δt',
          note: 'မော်လီကျူးများသည် Activation Energy (Ea) ထက်ကြီးသော စွမ်းအင်နှင့် မှန်ကန်သော ဦးတည်ချက်ဖြင့် ထိတိုက်မှသာ Product ဖြစ်ပေါ်သည်။',
          flashFront: 'Catalyst က ဘာကို လျှော့ချပေးသလဲ?',
          flashBack: 'Activation Energy (Ea) ကို လျှော့ချပေးသည်။',
        ),
      ],
    ),
    ChapterModel(
      id: 4,
      branch: 'physical',
      totalMinutes: 16,
      enTitle: 'Chemical Equilibrium',
      mmTitle: 'ဓာတုမျှခြေ',
      concepts: [
        ConceptModel(
          code: '4.1',
          readMinutes: 5,
          title: 'Dynamic Equilibrium & Le Chatelier',
          mmTitle: 'ဓာတုမျှခြေနှင့် လီရှာတဲလီယေး',
          equation: 'N₂(g) + 3H₂(g) ⇌ 2NH₃(g)   (ΔH = −92 kJ/mol)',
          note: 'Forward rate နှင့် Reverse rate တူညီနေသော အခြေအနေကို Dynamic Equilibrium ဟုခေါ်သည်။ ပြောင်းလဲမှုတစ်ခု ပြုလုပ်ပါက ထိုပြောင်းလဲမှုကို လျော့ပါးစေမည့်ဘက်သို့ ရွေ့လျားသည်။',
          flashFront: 'Catalyst ထည့်လျှင် Kc ပြောင်းသလား?',
          flashBack: 'မပြောင်းလဲပါ — မျှခြေရောက်မြန်စေရုံသာ ဖြစ်သည်။',
        ),
      ],
    ),
    ChapterModel(
      id: 5,
      branch: 'physical',
      totalMinutes: 15,
      enTitle: 'Acid-Base Reactions',
      mmTitle: 'အက်ဆစ်-ဘေ့စ် နှင့် pH',
      concepts: [
        ConceptModel(
          code: '5.1',
          readMinutes: 5,
          title: 'Brønsted-Lowry & pH Scale',
          mmTitle: 'pH တွက်ချက်မှုနှင့် ဘာဖာ',
          equation: 'pH = −log[H₃O⁺]   |   pH + pOH = 14',
          note: 'Acid သည် Proton (H⁺) ပေးသူဖြစ်ပြီး Base သည် Proton (H⁺) လက်ခံသူဖြစ်သည်။ Buffer solution သည် pH မပြောင်းအောင် ထိန်းပေးနိုင်သည်။',
          flashFront: '25°C တွင် Kw တန်ဖိုး?',
          flashBack: '1.0 × 10⁻¹⁴ ဖြစ်သည်။',
        ),
      ],
    ),
    ChapterModel(
      id: 6,
      branch: 'inorganic',
      totalMinutes: 12,
      enTitle: 'Transition Elements',
      mmTitle: 'အကူးအပြောင်း ဒြပ်စင်များ',
      concepts: [
        ConceptModel(
          code: '6.1',
          readMinutes: 5,
          title: '3d Series & Coloured Ions',
          mmTitle: '3d အုပ်စု ဖွဲ့စည်းပုံနှင့် အရောင်များ',
          equation: 'Cu (Z=29): [Ar] 3d¹⁰ 4s¹',
          note: 'မပြည့်သေးသော d-orbital ရှိခြင်းကြောင့် Oxidation state အမျိုးမျိုးနှင့် အရောင်ရှိသော အိုင်းယွန်းများ ဖြစ်ပေါ်သည်။',
          flashFront: 'Cu ဘာကြောင့် 3d¹⁰ 4s¹ ဖြစ်သလဲ?',
          flashBack:
              'Full-filled 3d¹⁰ subshell က ပိုတည်ငြိမ်သောကြောင့် ဖြစ်သည်။',
        ),
      ],
    ),
    ChapterModel(
      id: 7,
      branch: 'inorganic',
      totalMinutes: 10,
      enTitle: 'Green Environment',
      mmTitle: 'စိမ်းလန်းပတ်ဝန်းကျင်',
      concepts: [
        ConceptModel(
          code: '7.1',
          readMinutes: 4,
          title: 'Greenhouse Effect & Ozone Layer',
          mmTitle: 'ဖန်လုံအိမ်အာနိသင်နှင့် အိုဇုန်း',
          equation: 'O₃ + Cl• → ClO• + O₂',
          note: 'CFCs များမှ ထွက်လာသော Cl• radical သည် Stratosphere ရှိ အိုဇုန်းလွှာကို ပျက်စီးစေသည်။',
          flashFront: 'Acid rain ၏ pH တန်ဖိုး?',
          flashBack: 'pH 5.6 ထက် နိမ့်သည်။',
        ),
      ],
    ),
    ChapterModel(
      id: 8,
      branch: 'organic',
      totalMinutes: 18,
      enTitle: 'Organic & Polymers',
      mmTitle: 'အော်ဂဲနစ်နှင့် ပိုလီမာ',
      concepts: [
        ConceptModel(
          code: '8.1',
          readMinutes: 6,
          title: 'Esters, Amides & IR Spectroscopy',
          mmTitle: 'အော်ဂဲနစ်အုပ်စုများနှင့် IR',
          equation: 'R-COOH + R\'-OH ⇌ R-COOR\' + H₂O',
          note: 'Carboxylic acid နှင့် Alcohol တို့ H₂SO₄ catalyst ဖြင့် ဓာတ်ပြုလျှင် Ester ဖြစ်ပေါ်သည်။ C=O peak သည် IR spectrum တွင် 1700 cm⁻¹ ဝန်းကျင်၌ ပေါ်သည်။',
          flashFront: 'C=O IR stretching peak ဘယ်နားပေါ်သလဲ?',
          flashBack: '1700 cm⁻¹ ဝန်းကျင်တွင် ပြင်းထန်စွာ ပေါ်သည်။',
        ),
      ],
    ),
  ];

  static const List<QuizItem> quizzes = [
    QuizItem(
      chapterId: 1,
      type: 'tf',
      question: 'Hydrogen bonding သည် Intermolecular forces များထဲတွင် အားအပြင်းဆုံးဖြစ်သည်။',
      answer: 'true',
      explanation: 'မှန်ပါသည် — H-bonding သည် Dipole-dipole နှင့် London dispersion force တို့ထက် ပိုမိုအားပြင်းသည်။',
    ),
    QuizItem(
      chapterId: 1,
      type: 'mc',
      question: 'NaCl တွင် Na⁺ နှင့် Cl⁻ ကြားရှိ စည်းနှောင်မှုမှာ အဘယ်နည်း?',
      options: [
        'Covalent Bond',
        'Ionic Bond',
        'Metallic Bond',
        'Hydrogen Bond',
      ],
      answer: '1',
      explanation: 'အီလက်ထရွန် ကူးပြောင်းပြီး ဖြစ်ပေါ်သော Electrostatic attraction မှာ Ionic Bond ဖြစ်သည်။',
    ),
    QuizItem(
      chapterId: 1,
      type: 'fill',
      question: 'CH₄ မော်လီကျူး၏ Tetrahedral bond angle သည် ______° ဖြစ်သည်။',
      answer: '109.5',
      explanation: 'Lone pair မရှိသော Tetrahedral ထောင့်သည် 109.5° ဖြစ်သည်။',
    ),
    QuizItem(
      chapterId: 2,
      type: 'tf',
      question: 'Exothermic reaction တွင် ΔH သည် အနုတ် (−) ဖြစ်သည်။',
      answer: 'true',
      explanation: 'မှန်ပါသည် — အပူထုတ်လွှတ်သဖြင့် ΔH < 0 ဖြစ်သည်။',
    ),
    QuizItem(
      chapterId: 2,
      type: 'mc',
      question: 'Bond breaking ဖြစ်စဉ်သည် မည်သည့်အမျိုးအစားနည်း?',
      options: ['Exothermic', 'Endothermic', 'Neutral', 'Catalytic'],
      answer: '1',
      explanation:
          'စည်းနှောင်မှုဖြတ်ရန် စွမ်းအင်စုပ်ယူရသဖြင့် Endothermic (+) ဖြစ်သည်။',
    ),
    QuizItem(
      chapterId: 2,
      type: 'fill',
      question: 'စုစုပေါင်း Enthalpy ပြောင်းလဲမှုသည် လမ်းကြောင်းပေါ်မမူတည်ကြောင်း ဖော်ပြသည့်နိယာမမှာ ______ Law ဖြစ်သည်။',
      answer: 'Hess',
      explanation: 'Hess\'s Law ဖြစ်သည်။',
    ),
    QuizItem(
      chapterId: 5,
      type: 'fill',
      question: '25°C တွင် ရေသန့်၏ pH + pOH တန်ဖိုးသည် ______ နှင့် ညီမျှသည်။',
      answer: '14',
      explanation: 'Kw = 1.0 × 10⁻¹⁴ ဖြစ်သဖြင့် pH + pOH = 14 ဖြစ်သည်။',
    ),
  ];

  static List<QuizItem> quizzesFor(int chapterId, String type) {
    final exact = quizzes
        .where((q) => q.chapterId == chapterId && q.type == type)
        .toList();
    if (exact.isNotEmpty) return exact;
    return quizzes.where((q) => q.type == type).toList();
  }

  static const List<String> _symbols = [
    'H',
    'He',
    'Li',
    'Be',
    'B',
    'C',
    'N',
    'O',
    'F',
    'Ne',
    'Na',
    'Mg',
    'Al',
    'Si',
    'P',
    'S',
    'Cl',
    'Ar',
    'K',
    'Ca',
    'Sc',
    'Ti',
    'V',
    'Cr',
    'Mn',
    'Fe',
    'Co',
    'Ni',
    'Cu',
    'Zn',
    'Ga',
    'Ge',
    'As',
    'Se',
    'Br',
    'Kr',
    'Rb',
    'Sr',
    'Y',
    'Zr',
    'Nb',
    'Mo',
    'Tc',
    'Ru',
    'Rh',
    'Pd',
    'Ag',
    'Cd',
    'In',
    'Sn',
    'Sb',
    'Te',
    'I',
    'Xe',
    'Cs',
    'Ba',
    'La',
    'Ce',
    'Pr',
    'Nd',
    'Pm',
    'Sm',
    'Eu',
    'Gd',
    'Tb',
    'Dy',
    'Ho',
    'Er',
    'Tm',
    'Yb',
    'Lu',
    'Hf',
    'Ta',
    'W',
    'Re',
    'Os',
    'Ir',
    'Pt',
    'Au',
    'Hg',
    'Tl',
    'Pb',
    'Bi',
    'Po',
    'At',
    'Rn',
    'Fr',
    'Ra',
    'Ac',
    'Th',
    'Pa',
    'U',
    'Np',
    'Pu',
    'Am',
    'Cm',
    'Bk',
    'Cf',
    'Es',
    'Fm',
    'Md',
    'No',
    'Lr',
    'Rf',
    'Db',
    'Sg',
    'Bh',
    'Hs',
    'Mt',
    'Ds',
    'Rg',
    'Cn',
    'Nh',
    'Fl',
    'Mc',
    'Lv',
    'Ts',
    'Og',
  ];

  static (int, int) _positionOf(int z) {
    if (z == 1) return (1, 1);
    if (z == 2) return (1, 18);
    if (z <= 4) return (2, z - 2);
    if (z <= 10) return (2, z + 8);
    if (z <= 12) return (3, z - 10);
    if (z <= 18) return (3, z);
    if (z <= 36) return (4, z - 18);
    if (z <= 54) return (5, z - 36);
    if (z <= 56) return (6, z - 54);
    if (z <= 71) return (8, z - 54);
    if (z <= 86) return (6, z - 68);
    if (z <= 88) return (7, z - 86);
    if (z <= 103) return (9, z - 86);
    return (7, z - 100);
  }

  static List<int> _shellsOf(int z) {
    const caps = [2, 8, 18, 32, 32, 18, 8];
    final out = <int>[];
    var rem = z;
    for (final cap in caps) {
      if (rem <= 0) break;
      final take = rem < cap ? rem : cap;
      out.add(take);
      rem -= take;
    }
    return out;
  }

  static List<ElementInfo>? _cached118;

  static List<ElementInfo> get all118Elements {
    if (_cached118 != null) return _cached118!;
    final list = <ElementInfo>[];
    for (int z = 1; z <= 118; z++) {
      final (r, c) = _positionOf(z);
      String fam;
      String lbl;
      if (r >= 8) {
        fam = 'lanth';
        lbl = 'Lanthanide / Actinide';
      } else if (c == 18) {
        fam = 'noble';
        lbl = 'Noble Gas';
      } else if (c <= 2 && z > 1) {
        fam = 'alkali';
        lbl = 'Alkali / Alkaline Metal';
      } else if (c >= 3 && c <= 12) {
        fam = 'trans';
        lbl = 'Transition Metal';
      } else {
        fam = 'nonmetal';
        lbl = 'Non-Metal / Metalloid';
      }
      list.add(
        ElementInfo(
          number: z,
          symbol: _symbols[z - 1],
          row: r,
          col: c,
          family: fam,
          familyLabel: lbl,
          shells: _shellsOf(z),
        ),
      );
    }
    _cached118 = list;
    return list;
  }

  static const Map<String, double> _atomicMasses = {
    'H': 1.008,
    'He': 4.003,
    'Li': 6.94,
    'Be': 9.012,
    'B': 10.81,
    'C': 12.011,
    'N': 14.007,
    'O': 15.999,
    'F': 18.998,
    'Na': 22.990,
    'Mg': 24.305,
    'Al': 26.982,
    'Si': 28.085,
    'P': 30.974,
    'S': 32.06,
    'Cl': 35.45,
    'K': 39.098,
    'Ca': 40.078,
    'Cr': 51.996,
    'Mn': 54.938,
    'Fe': 55.845,
    'Cu': 63.546,
    'Zn': 65.38,
    'Br': 79.904,
    'Ag': 107.87,
    'I': 126.90,
    'Ba': 137.33,
  };

  static ({String? error, double total, String detail}) calculateMolarMass(
    String formula,
  ) {
    final trimmed = formula.trim();
    if (trimmed.isEmpty) {
      return (error: 'Formula ရိုက်ထည့်ပါ (ဥပမာ H2SO4)', total: 0, detail: '');
    }
    final reg = RegExp(r'([A-Z][a-z]?)(\d*)');
    final matches = reg.allMatches(trimmed).toList();
    if (matches.isEmpty) {
      return (error: 'Formula ပုံစံ မမှန်ပါ', total: 0, detail: '');
    }
    var sum = 0.0;
    final parts = <String>[];
    for (final m in matches) {
      final sym = m.group(1)!;
      final cntStr = m.group(2);
      final cnt = (cntStr == null || cntStr.isEmpty) ? 1 : int.parse(cntStr);
      final mass = _atomicMasses[sym];
      if (mass == null) {
        return (error: 'Unknown element: $sym', total: 0, detail: '');
      }
      final sub = mass * cnt;
      sum += sub;
      parts.add('$cnt×$sym (${sub.toStringAsFixed(2)})');
    }
    return (error: null, total: sum, detail: parts.join(' + '));
  }
}
