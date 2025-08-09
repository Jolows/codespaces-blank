import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

// App Themes
import 'package:betban/core/themes/app_theme.dart';

// Authentication Screens
import 'features/auth/presentation/welcome_screen.dart';
import 'features/auth/presentation/login_screen.dart';
import 'features/auth/presentation/sign_up_screen.dart';

// Tabs
import 'features/tabs/tabs_screen.dart';

// Block
import 'features/block/presentation/block_an_app_screen.dart';
import 'features/block/presentation/block_a_website_screen.dart';

import 'features/block/presentation/app_block_confirmation_screen.dart';
import 'features/block/presentation/website_block_confirmation_screen.dart';

void main() {
  runApp(const BetBanApp());
}

class BetBanApp extends StatelessWidget {
  const BetBanApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // debugShowCheckedModeBanner: false,
      theme: AppTheme.theme,
      home: TabsScreen(),
    );
  }
}
