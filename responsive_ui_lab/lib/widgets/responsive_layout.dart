import 'package:flutter/material.dart';
import '../services/responsive_service.dart';
import '../screens/dashboard_screen.dart';
import 'side_menu.dart';

class ResponsiveLayout extends StatelessWidget {
  const ResponsiveLayout({super.key});

  @override
  Widget build(BuildContext context) {
    if (ResponsiveService.isMobile(context)) {
      return Scaffold(
        body: DashboardScreen(),
      );
    }

    if (ResponsiveService.isTablet(context)) {
      return Scaffold(
        appBar: AppBar(title: Text('Dashboard')),
        body: DashboardScreen(),
      );
    }

    return Scaffold(
      body: Row(
        children: [
          SideMenu(),
          Expanded(child: DashboardScreen()),
        ],
      ),
    );
  }
}
