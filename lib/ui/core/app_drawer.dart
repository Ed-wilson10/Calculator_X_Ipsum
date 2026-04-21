import 'package:flutter/material.dart';
import '../../routing/app_router.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: Colors.black,
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: BoxDecoration(color: Colors.red),
            child: Text(
              "Calculator X Ipsum",
              style: GoogleFonts.orbitron(color: Colors.white, fontSize: 25, fontWeight: FontWeight.bold),
            ),
          ),
          ListTile(
            leading: Icon(Icons.calculate, color: Colors.white),
            title: Text("Calculator", style: TextStyle(color: Colors.white)),
            onTap: () {
              Navigator.of(context).pop();
              context.read<AppRouterDelegate>().navigateTo('/');
            },
          ),
          ListTile(
            leading: Icon(Icons.text_fields, color: Colors.white),
            title: Text("Lorem Ipsum", style: TextStyle(color: Colors.white)),
            onTap: () {
              Navigator.of(context).pop();
              context.read<AppRouterDelegate>().navigateTo('/lorem');
            },
          ),
          ListTile(
            leading: Icon(Icons.dining, color: Colors.white),
            title: Text("Bacon Ipsum", style: TextStyle(color: Colors.white)),
            onTap: () {
              Navigator.of(context).pop();
              context.read<AppRouterDelegate>().navigateTo('/bacon');
            },
          ),
        ],
      ),
    );
  }
}