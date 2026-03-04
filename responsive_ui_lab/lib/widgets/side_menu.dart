import 'package:flutter/material.dart';

class SideMenu extends StatelessWidget {
  const SideMenu({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 260,
      color: Colors.blue[900],
      child: Column(
        children: [
          const SizedBox(height: 40),
          const Icon(Icons.dashboard, size: 60, color: Colors.white),
          const SizedBox(height: 20),
          _menuItem(Icons.dashboard, "Dashboard"),
          _menuItem(Icons.analytics, "Analytics"),
          _menuItem(Icons.shopping_cart, "Orders"),
          const Spacer(),
          _menuItem(Icons.logout, "Logout"),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _menuItem(IconData icon, String title) {
    return ListTile(
      leading: Icon(icon, color: Colors.white70),
      title: Text(title, style: const TextStyle(color: Colors.white)),
      onTap: () {},
    );
  }
}
