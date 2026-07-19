import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'bottom_nav_new.dart';

class NavigationWrapper extends StatelessWidget {
  const NavigationWrapper({
    required this.navigationShell,
    super.key,
  });

  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: navigationShell,
      bottomNavigationBar: BottomNavNew(navigationShell: navigationShell),
    );
  }
}
