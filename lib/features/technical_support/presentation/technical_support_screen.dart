import 'package:flutter/material.dart';

// App Themes
import 'package:betban/core/themes/constants/app_colors.dart';

class TechnicalSupportScreen extends StatelessWidget {
  const TechnicalSupportScreen({super.key});

  @override
  Widget build(context) {
    return Container(
      color: AppColors.blueColorScheme.background,
      height: double.infinity,
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 30),
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'CONTACT SUPPORT',
              style: Theme.of(context).textTheme.titleLarge!.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 20,
              ),
            ),
            SizedBox(height: 15),
            IntrinsicWidth(
              child: SizedBox(
                child: Column(
                  children: [
                    Container(color: Colors.white.withOpacity(0.5), height: 1),
                    SizedBox(height: 15),
                    Row(
                      children: [
                        ElevatedButton(
                          onPressed: () {},
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Color(
                              0xFF0B926E,
                            ).withOpacity(0.25),
                            fixedSize: Size(120, 15),
                            padding: EdgeInsets.symmetric(
                              horizontal: 0,
                              vertical: 0,
                            ),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.email,
                                color: AppColors.greenColorScheme.primary,
                                size: 25,
                              ),
                              SizedBox(width: 10),
                              Text(
                                'Email',
                                style: Theme.of(context).textTheme.titleSmall!
                                    .copyWith(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 15,
                                    ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(width: 20),
                        ElevatedButton(
                          onPressed: () {},
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Color(
                              0xFF0B926E,
                            ).withOpacity(0.25),
                            fixedSize: Size(120, 15),
                            padding: EdgeInsets.symmetric(
                              horizontal: 0,
                              vertical: 0,
                            ),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.chat,
                                color: AppColors.greenColorScheme.primary,
                                size: 25,
                              ),
                              SizedBox(width: 10),
                              Text(
                                'Chat',
                                style: Theme.of(context).textTheme.titleSmall!
                                    .copyWith(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 15,
                                    ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 20),
            Text(
              'You\'re not alone. We\'re here to support you on your journey to a better life, free from addiction.',
              style: Theme.of(context).textTheme.titleSmall!.copyWith(
                color: Colors.white.withOpacity(0.8),
                fontWeight: FontWeight.normal,
                fontSize: 13,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
