import 'package:evently_app_c21/core/config/constants/app_strings.dart';
import 'package:evently_app_c21/core/config/routing/app_routing_name.dart';
import 'package:evently_app_c21/core/config/theme/app_colors.dart';
import 'package:evently_app_c21/core/gen/assets.gen.dart';
import 'package:evently_app_c21/main.dart';
import 'package:evently_app_c21/modules/layout/pages/favorite_view.dart';
import 'package:evently_app_c21/modules/layout/pages/home_view.dart';
import 'package:evently_app_c21/modules/layout/pages/profile_view.dart';
import 'package:flutter/material.dart';

class LayoutView extends StatefulWidget {
  const LayoutView({super.key});

  @override
  State<LayoutView> createState() => _LayoutViewState();
}

class _LayoutViewState extends State<LayoutView> {
  final List<Widget> _screens = [HomeView(), FavoriteView(), ProfileView()];
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      body: _screens[_selectedIndex],
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          navigatorKey.currentState!.pushNamed(AppRoutingNames.addEvents);
        },
        backgroundColor: theme.primaryColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(65),
        ),
        child: Icon(Icons.add, color: AppColors.white),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        selectedItemColor: theme.primaryColor,
        unselectedItemColor: theme.bottomNavigationBarTheme.unselectedItemColor,
        items: [
          BottomNavigationBarItem(
            icon: Assets.icons.homeIcn.svg(),
            activeIcon: Assets.icons.selectedHomeIcn.svg(
              colorFilter: ColorFilter.mode(
                theme.bottomNavigationBarTheme.selectedItemColor!,
                BlendMode.srcIn,
              ),
            ),
            label: AppStrings.home,
          ),
          BottomNavigationBarItem(
            icon: Assets.icons.heartIcn.svg(),
            activeIcon: Assets.icons.selectedHeartIcn.svg(
              colorFilter: ColorFilter.mode(
                theme.bottomNavigationBarTheme.selectedItemColor!,
                BlendMode.srcIn,
              ),
            ),
            label: AppStrings.favorite,
          ),
          BottomNavigationBarItem(
            icon: Assets.icons.profileIcn.svg(),
            activeIcon: Assets.icons.selectedProfileIcn.svg(
              colorFilter: ColorFilter.mode(
                theme.bottomNavigationBarTheme.selectedItemColor!,
                BlendMode.srcIn,
              ),
            ),
            label: AppStrings.profile,
          ),
        ],
      ),
    );
  }
}
