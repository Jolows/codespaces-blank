import 'package:betban/features/block/presentation/block_an_app_screen.dart';
import 'package:flutter/material.dart';

// App Themes
import 'package:betban/core/themes/constants/app_colors.dart';

// Block
import '/features/block/presentation/block_screen.dart';

// Progress
import '/features/progress/presentation/progress_screen.dart';

// Motivational Quotes
import '/features/motivational_quotes/presentation/motivational_quotes_screen.dart';

// Profile
import '/features/profile/presentation/profile_screen.dart';

// Subscription
import '/features/subscription_management/presentation/subscription_management_screen.dart';

// Technical Support
import '/features/technical_support/presentation/technical_support_screen.dart';

// Tabs
import '/features/tabs/bottom_navigation.dart';
import '/features/tabs/main_drawer.dart';

class TabsScreen extends StatefulWidget {
  const TabsScreen({super.key});

  @override
  State<TabsScreen> createState() {
    return _TabsScreenState();
  }
}

class _TabsScreenState extends State<TabsScreen> {
  final _scaffoldKey = GlobalKey<ScaffoldState>();

  void _setScreen(String identifier) async {
    Navigator.of(context).pop();
  }

  @override
  Widget build(context) {
    return Scaffold(
      key: _scaffoldKey,
      extendBody: true,
      extendBodyBehindAppBar: true,

      // App Bar
      appBar: AppBar(
        automaticallyImplyLeading: false,
        titleSpacing: 0,
        leadingWidth: 70, 

        // Drawer Head

        // Drawer Button
        leading: IconButton(
          icon: Padding(
            padding: EdgeInsets.symmetric(horizontal: 20),
            child: Icon(Icons.menu, color: Colors.white, size: 50),
          ),
          onPressed: () => _scaffoldKey.currentState?.openDrawer(),
          
        ),

        backgroundColor: AppColors.blueColorScheme.onBackground,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        toolbarHeight: 100,
        title: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Align(
            alignment: Alignment.centerRight,
            child: Image.asset('assets/images/betban-logo.png', width: 120),
          ),
        ),
      ),

      // Drawer
      drawer: MainDrawer(onSelectScreen: _setScreen),

      // Active Screens
      body: TechnicalSupportScreen(),

      // Bottom Navigation
      bottomNavigationBar: BottomNavigation(),
    );
  }
}
