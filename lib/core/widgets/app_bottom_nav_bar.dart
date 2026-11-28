import 'package:flutter/material.dart';

class AppBottomNavBar extends StatelessWidget {
  const AppBottomNavBar({
    super.key,
    required this.selectedIndex,
    required this.onSelected,
    this.onCreate,
    this.onSettings,
  });

  final int selectedIndex;
  final ValueChanged<int> onSelected;
  final VoidCallback? onCreate;
  final VoidCallback? onSettings;

  @override
  Widget build(BuildContext context) {
    const items = [
      (icon: Icons.home_outlined),
      (icon: Icons.search),
      (icon: Icons.add),
      (icon: Icons.bookmark_border),
      (icon: Icons.settings_outlined),
    ];
    return SafeArea(
      top: false,
      child: Container(
        height: 68,
        decoration: const BoxDecoration(
          color: Color(0xFF121212),
          border: Border(top: BorderSide(color: Color(0xFF292929))),
        ),
        child: Row(
          children: List.generate(items.length, (index) {
            final item = items[index];
            if (index == 2) {
              return Expanded(
                child: Center(
                  child: SizedBox(
                    width: 42,
                    height: 42,
                    child: IconButton.filled(
                      onPressed: onCreate,
                      padding: EdgeInsets.zero,
                      style: IconButton.styleFrom(
                        backgroundColor: const Color(0xFF9D65FF),
                        foregroundColor: Colors.white,
                      ),
                      icon: const Icon(Icons.add, size: 23),
                    ),
                  ),
                ),
              );
            }
            final itemIndex = index > 2 ? index - 1 : index;
            final isSelected = selectedIndex == itemIndex;
            return Expanded(
              child: InkWell(
                onTap: index == 4 && onSettings != null
                    ? onSettings
                    : () => onSelected(itemIndex),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      item.icon,
                      size: 22,
                      color: isSelected
                          ? const Color(0xFFFFE600)
                          : const Color(0xFF9E9E9E),
                    ),
                  ],
                ),
              ),
            );
          }),
        ),
      ),
    );
  }
}
