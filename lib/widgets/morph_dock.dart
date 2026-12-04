import 'package:material_ui/material_ui.dart';

import '../theme/chem_theme.dart';

class MorphDockItem {
  final IconData icon;
  final String label;

  const MorphDockItem({required this.icon, required this.label});
}

/// 4-Tab Expanding Morph Pill Floating Dock with elastic spring animation.
class ExpandingMorphDock extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onSelect;
  final ChemColors colors;

  const ExpandingMorphDock({
    super.key,
    required this.currentIndex,
    required this.onSelect,
    required this.colors,
  });

  static const List<MorphDockItem> items = [
    MorphDockItem(icon: Icons.menu_book_rounded, label: 'သင်ခန်းစာ'),
    MorphDockItem(icon: Icons.check_box_outlined, label: 'လေ့ကျင့်ခန်း'),
    MorphDockItem(icon: Icons.grid_view_rounded, label: 'Periodic'),
    MorphDockItem(icon: Icons.bookmark_rounded, label: 'ကိရိယာ/သိမ်း'),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      padding: const EdgeInsets.all(7),
      height: 64,
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(99),
        border: Border.all(color: colors.borderStrong),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: colors.isDark ? 0.45 : 0.11),
            blurRadius: 28,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Row(
        children: List.generate(items.length, (i) {
          final active = i == currentIndex;
          final item = items[i];
          return Expanded(
            flex: active ? 22 : 10,
            child: GestureDetector(
              onTap: () => onSelect(i),
              behavior: HitTestBehavior.opaque,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeOutBack,
                height: 50,
                padding: const EdgeInsets.symmetric(horizontal: 10),
                decoration: BoxDecoration(
                  color: active ? colors.primary : Colors.transparent,
                  borderRadius: BorderRadius.circular(99),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    AnimatedScale(
                      scale: active ? 1.12 : 1.0,
                      duration: const Duration(milliseconds: 260),
                      curve: Curves.easeOutBack,
                      child: Icon(
                        item.icon,
                        size: 20,
                        color: active ? colors.primaryFg : colors.ink3,
                      ),
                    ),
                    if (active) ...[
                      const SizedBox(width: 6),
                      Flexible(
                        child: Text(
                          item.label,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 11.5,
                            fontWeight: FontWeight.w800,
                            color: colors.primaryFg,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}
