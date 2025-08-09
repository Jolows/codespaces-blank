import 'package:flutter/material.dart';

import 'package:betban/core/themes/constants/app_colors.dart';

class MainDrawer extends StatelessWidget {
  const MainDrawer({super.key, required this.onSelectScreen});

  final void Function(String identifier) onSelectScreen;

  @override
  Widget build(context) {
    return Drawer(
      backgroundColor: AppColors.blueColorScheme.onBackground,
      shadowColor: Colors.transparent,
      child: Column(
        children: [
          DrawerHeader(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [AppColors.greenColorScheme.primary, AppColors.blueColorScheme.background],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
            child: Container(
              alignment: Alignment.center,
              child: Icon(Icons.cancel, color: Colors.white, size: 100),
            ),
          ),
          ListTile(
            leading: Icon(Icons.person, size: 26, color: Colors.white),
            title: Text(
              'My Account',
              style: Theme.of(context).textTheme.bodyMedium!,
            ),
          ),
          ListTile(
            leading: Icon(Icons.pending, size: 26, color: Colors.white),
            title: Text(
              'My Subscription',
              style: Theme.of(context).textTheme.bodyMedium!,
            ),
          ),
          ListTile(
            leading: Icon(Icons.block, size: 26, color: Colors.white),
            title: Text(
              'Block Website/App',
              style: Theme.of(context).textTheme.bodyMedium!,
            ),
          ),
          ListTile(
            leading: Icon(Icons.help, size: 26, color: Colors.white),
            title: Text(
              'Technical Support',
              style: Theme.of(context).textTheme.bodyMedium!,
            ),
          ),
        ],
      ),
    );
  }
}
