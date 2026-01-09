import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:mind_sprint/core/constants/app_assets.dart';
import 'package:mind_sprint/core/utils/l10n_extensions.dart';
import 'package:mind_sprint/core/utils/utils.dart';

class MainWrapperScreen extends StatelessWidget {
  const MainWrapperScreen({super.key, required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context) {
    int currentBarIndex = navigationShell.currentIndex;
    if (currentBarIndex >= 2) {
      currentBarIndex += 1;
    }

    final theme = Theme.of(context);
    final selectedColor = theme.colorScheme.secondary;
    final unselectedColor = theme.bottomNavigationBarTheme.unselectedItemColor;

    Widget buildIcon(String assetPath, int index, {double? height}) {
      final isSelected = currentBarIndex == index;
      return SvgPicture.asset(
        assetPath,
        height: height,
        colorFilter: ColorFilter.mode(
          isSelected ? selectedColor : unselectedColor ?? Colors.grey,
          BlendMode.srcIn,
        ),
      );
    }

    return Scaffold(
      body: navigationShell,
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentBarIndex,
        onTap: (index) {
          if (index == 2) {
            showAddBottomSheet(context, const Center(child: Text("Вибір гри")));
          } else {
            int branchIndex = index > 2 ? index - 1 : index;
            navigationShell.goBranch(
              branchIndex,
              initialLocation: index == navigationShell.currentIndex,
            );
          }
        },
        items: [
          BottomNavigationBarItem(
            icon: buildIcon(AppIcons.home, 0),
            label: context.l10n.navtraining,
          ),
          BottomNavigationBarItem(
            icon: buildIcon(AppIcons.tutorial, 1),
            label: context.l10n.navtechniques,
          ),
          BottomNavigationBarItem(
            icon: SvgPicture.asset(
              AppIcons.centerButton,
              height: 48,
            ),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: buildIcon(AppIcons.rating, 3),
            label: context.l10n.navrating,
          ),
          BottomNavigationBarItem(
            icon: buildIcon(AppIcons.profile, 4),
            label: context.l10n.navprofile,
          ),
        ],
      ),
    );
  }
}