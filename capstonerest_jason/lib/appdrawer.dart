import 'package:capstonerest_jason/loginstate.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    // Get the current route name to highlight the active item
    final currentRoute = ModalRoute.of(context)?.settings.name;

    return Drawer(
      child: ListView(
        children: [
          const DrawerHeader(
            decoration: BoxDecoration(color: Colors.indigo),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.notifications_active, color: Colors.white, size: 60),
                SizedBox(height: 10),
                Text(
                  "NextGen Reminder",
                  style: TextStyle(color: Colors.white, fontSize: 22),
                ),
              ],
            ),
          ),

          ListTile(
            leading: const Icon(Icons.home),
            title: const Text("Home"),
            onTap: () => context.go('/'),
          ),
          ListTile(
            leading: const Icon(Icons.event),
            title: const Text("Create Event"),
            onTap: () => context.go('/events'),
          ),
          ListTile(
            leading: const Icon(Icons.event),
            title: const Text("List Events"),
            onTap: () => context.go('/list-events'),
          ),
          ListTile(
            leading: const Icon(Icons.calendar_month),
            title: const Text("Calendar"),
            onTap: () => context.go('/calendar'),
          ),
          ListTile(
            leading: const Icon(Icons.map),
            title: const Text("Map"),
            onTap: () => context.go('/map'),
          ),
          ListTile(
            leading: const Icon(Icons.photo_camera),
            title: const Text("Photos"),
            onTap: () => context.go('/photos'),
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.logout),
            title: const Text("Logout"),
            onTap: () => {loginState.logout(), context.go('/login')},
          ),
        ],
      ),
    );
  }
}
