import 'package:flutter/material.dart';

// BetBan Theme
import 'package:betban/core/themes/constants/app_colors.dart';

class BlockScreen extends StatelessWidget {
  const BlockScreen({super.key});

  @override
  Widget build(context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 50),
      decoration: BoxDecoration(color: AppColors.blueColorScheme.background),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [

          // Text
          Align(
            alignment: Alignment.centerLeft,
            child: Text(
              'Block Gambling Site Or App',
              style: Theme.of(context).textTheme.titleLarge!.copyWith(
                color: Colors.white,
                fontSize: 33,
                fontWeight: FontWeight.w900,
              ),
            ),
          ),

          SizedBox(height: 30,),

          // Block An App Button
          ElevatedButton(onPressed: () {}, child: Text('Block an app')),
          
          SizedBox(height: 20),
          
          // Block A Website Button
          ElevatedButton(onPressed: () {}, child: Text('Block a website')),
        ],
      ),
    );
  }
}
