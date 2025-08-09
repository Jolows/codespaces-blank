import 'package:flutter/material.dart';

import 'package:betban/core/themes/constants/app_colors.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(context) {
    return Container(
      color: AppColors.greenColorScheme.primary,
      height: double.infinity,
      padding: EdgeInsets.all(20),
      child: SingleChildScrollView(
        child: SafeArea(
          maintainBottomViewPadding: true,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(30),
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.3),
                  border: Border.all(color: Colors.white),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Row(
                      children: [
                        Image.asset(
                          'assets/images/dummy-profile-1.png',
                          width: 80,
                        ),
                        SizedBox(width: 15),
                        Text(
                          'Alex Guyabano',
                          style: Theme.of(context).textTheme.titleLarge!
                              .copyWith(
                                color: Colors.white,
                                fontWeight: FontWeight.w900,
                                fontSize: 25,
                              ),
                        ),
                      ],
                    ),
                    SizedBox(height: 15),
                    Container(height: 1, color: Colors.white.withOpacity(0.5)),
                    SizedBox(height: 15),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Current Status',
                          style: Theme.of(context).textTheme.titleMedium!
                              .copyWith(
                                color: Colors.white,
                                fontWeight: FontWeight.w500,
                                fontSize: 16,
                              ),
                        ),
                        Container(
                          width: 120,
                          alignment: Alignment.center,
                          decoration: ShapeDecoration(
                            shape: StadiumBorder(),
                            color: AppColors.greenColorScheme.primary,
                          ),
                          child: Text(
                            'Active',
                            style: Theme.of(context).textTheme.titleMedium!
                                .copyWith(
                                  color: Colors.black,
                                  fontWeight: FontWeight.w500,
                                  fontSize: 16,
                                ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 15),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Goal',
                          style: Theme.of(context).textTheme.titleMedium!
                              .copyWith(
                                color: Colors.white,
                                fontWeight: FontWeight.w500,
                                fontSize: 16,
                              ),
                        ),
                        Container(
                          width: 120,
                          alignment: Alignment.center,
                          decoration: ShapeDecoration(
                            shape: StadiumBorder(),
                            color: AppColors.greenColorScheme.primary,
                          ),
                          child: Text(
                            '6/12mo',
                            softWrap: false,
                            style: Theme.of(context).textTheme.titleMedium!
                                .copyWith(
                                  color: Colors.black,
                                  fontWeight: FontWeight.w500,
                                  fontSize: 16,
                                ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 15),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Apps & Websites Blocked',
                          style: Theme.of(context).textTheme.titleMedium!
                              .copyWith(
                                color: Colors.white,
                                fontWeight: FontWeight.w500,
                                fontSize: 16,
                              ),
                        ),
                        Container(
                          width: 120,
                          alignment: Alignment.center,
                          decoration: ShapeDecoration(
                            shape: StadiumBorder(),
                            color: AppColors.greenColorScheme.primary,
                          ),
                          child: Text(
                            '115',
                            style: Theme.of(context).textTheme.titleMedium!
                                .copyWith(
                                  color: Colors.black,
                                  fontWeight: FontWeight.w500,
                                  fontSize: 16,
                                ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: 20),
              Container(
                padding: EdgeInsets.all(10),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Text(
                          'Recovery Plan',
                          style: Theme.of(context).textTheme.titleLarge!.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.w900,
                            fontSize: 20,
                          ),
                        ),
                        SizedBox(width: 15),
                        Image.asset('assets/icons/recovery-plan-icon.png', width: 20),
                      ],
                    ),
                    
                    Image.asset('assets/images/recovery-plan-graph.png', width: double.infinity),
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
