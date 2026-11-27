import 'package:material_ui/material_ui.dart';

import '../core/theme/app_theme.dart';

class BottomNavigation extends StatelessWidget {
  const BottomNavigation({
    super.key,
    required this.selectedIndex,
    required this.onDestinationSelected,
  });

  final int selectedIndex;
  final ValueChanged<int> onDestinationSelected;

  @override
  Widget build(BuildContext context) {
    return NavigationBar(
      // Account (index 3) is an action, never a selected page.
      selectedIndex: selectedIndex > 2 ? 0 : selectedIndex,
      onDestinationSelected: (index) {
        // "Account" (last tab) is a logout action, not a page, so the
        // dashboard's 3-page stack never receives index 3.
        if (index == 3) {
          Navigator.of(context).pushNamedAndRemoveUntil('/', (route) => false);
          return;
        }
        onDestinationSelected(index);
      },
      backgroundColor: CampusColors.background,
      indicatorColor: CampusColors.terracottaSoft,
      elevation: 0,
      height: 72,
      destinations: const [
        NavigationDestination(
          icon: Icon(Icons.explore_outlined),
          selectedIcon: Icon(Icons.explore),
          label: 'Directory',
        ),
        NavigationDestination(
          icon: Icon(Icons.notifications_none),
          selectedIcon: Icon(Icons.notifications),
          label: 'Updates',
        ),
        NavigationDestination(
          icon: Icon(Icons.person_outline),
          selectedIcon: Icon(Icons.person),
          label: 'My Profile',
        ),
        NavigationDestination(
          icon: Icon(Icons.logout),
          selectedIcon: Icon(Icons.logout),
          label: 'Account',
        ),
      ],
    );
  }
}
