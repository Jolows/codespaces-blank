import 'package:flutter/material.dart';

// App Themes
import 'package:betban/core/themes/constants/app_colors.dart';

class MotivationalQuotesScreen extends StatelessWidget {
  const MotivationalQuotesScreen({super.key});

  @override
  Widget build(context) {
    return Container(
      padding: EdgeInsets.all(20),
      color: AppColors.blueColorScheme.background,
      child: SingleChildScrollView(
        child: SafeArea(
          maintainBottomViewPadding: true,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Daily Reminders',
                  style: Theme.of(context).textTheme.titleLarge!.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w900,
                    fontSize: 30,
                  ),
                ),
              ),
              SizedBox(height: 30),
              IntrinsicHeight(
                child: Stack(
                  children: [
                    Column(
                      children: [
                        SizedBox(height: 20),
                        Container(
                          width: double.infinity,
                          padding: EdgeInsets.symmetric(
                            horizontal: 50,
                            vertical: 50,
                          ),
                          decoration: BoxDecoration(
                            // color: Colors.black.withOpacity(0.3),
                            border: Border.all(
                              color: Colors.white.withOpacity(0.5),
                            ),
                            borderRadius: BorderRadius.circular(15),
                          ),
                          child: Text(
                            'Casinos don\'t run on losers—they run because most people lose.',
                            style: Theme.of(context).textTheme.titleMedium!
                                .copyWith(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w600,
                                  fontSize: 18,
                                ),
                          ),
                        ),
                      ],
                    ),
                    Padding(
                      padding: const EdgeInsets.only(right: 10),
                      child: Align(
                        alignment: Alignment.topRight,
                        child: Image.asset(
                          'assets/icons/quote-icon.png',
                          height: 50,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 20),
              IntrinsicHeight(
                child: Stack(
                  children: [
                    Column(
                      children: [
                        SizedBox(height: 20),
                        Container(
                          width: double.infinity,
                          padding: EdgeInsets.symmetric(
                            horizontal: 50,
                            vertical: 50,
                          ),
                          decoration: BoxDecoration(
                            // color: Colors.black.withOpacity(0.3),
                            border: Border.all(
                              color: Colors.white.withOpacity(0.5),
                            ),
                            borderRadius: BorderRadius.circular(15),
                          ),
                          child: Text(
                            'Gambling turns dreams into debt, not riches.',
                            style: Theme.of(context).textTheme.titleMedium!
                                .copyWith(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w600,
                                  fontSize: 18,
                                ),
                          ),
                        ),
                      ],
                    ),
                    Padding(
                      padding: const EdgeInsets.only(right: 10),
                      child: Align(
                        alignment: Alignment.topRight,
                        child: Image.asset(
                          'assets/icons/quote-icon.png',
                          height: 50,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 30),
              IntrinsicHeight(
                child: Stack(
                  children: [
                    Column(
                      children: [
                        SizedBox(height: 20),
                        Container(
                          width: double.infinity,
                          padding: EdgeInsets.symmetric(
                            horizontal: 50,
                            vertical: 50,
                          ),
                          decoration: BoxDecoration(
                            // color: Colors.black.withOpacity(0.3),
                            border: Border.all(
                              color: Colors.white.withOpacity(0.5),
                            ),
                            borderRadius: BorderRadius.circular(15),
                          ),
                          child: Text(
                            'Every day you don’t gamble is a day you take back control.',
                            style: Theme.of(context).textTheme.titleMedium!
                                .copyWith(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w600,
                                  fontSize: 18,
                                ),
                          ),
                        ),
                      ],
                    ),
                    Padding(
                      padding: const EdgeInsets.only(right: 10),
                      child: Align(
                        alignment: Alignment.topRight,
                        child: Image.asset(
                          'assets/icons/quote-icon.png',
                          height: 50,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 30),
              IntrinsicHeight(
                child: Stack(
                  children: [
                    Column(
                      children: [
                        SizedBox(height: 20),
                        Container(
                          width: double.infinity,
                          padding: EdgeInsets.symmetric(
                            horizontal: 50,
                            vertical: 50,
                          ),
                          decoration: BoxDecoration(
                            // color: Colors.black.withOpacity(0.3),
                            border: Border.all(
                              color: Colors.white.withOpacity(0.5),
                            ),
                            borderRadius: BorderRadius.circular(15),
                          ),
                          child: Text(
                            'Over 90% of gamblers lose money in the long run.',
                            style: Theme.of(context).textTheme.titleMedium!
                                .copyWith(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w600,
                                  fontSize: 18,
                                ),
                          ),
                        ),
                      ],
                    ),
                    Padding(
                      padding: const EdgeInsets.only(right: 10),
                      child: Align(
                        alignment: Alignment.topRight,
                        child: Image.asset(
                          'assets/icons/quote-icon.png',
                          height: 50,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 100)
            ],
          ),
        ),
      ),
    );
  }
}
