import 'package:flutter/material.dart';
import 'package:flutter_switch/flutter_switch.dart';

// App Themes
import 'package:betban/core/themes/constants/app_colors.dart';

class SubscriptionManagementScreen extends StatefulWidget {
  const SubscriptionManagementScreen({super.key});

  @override
  State<SubscriptionManagementScreen> createState() {
    return _SubscriptionManagementScreenState();
  }
}

class _SubscriptionManagementScreenState
    extends State<SubscriptionManagementScreen> {
  bool isToggledReceiveNotifications = false;
  bool isToggledAutoRenew = false;

  @override
  Widget build(context) {
    return Container(
      color: AppColors.blueColorScheme.background,
      height: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 20),
      child: SafeArea(
        maintainBottomViewPadding: true,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(30),
              decoration: BoxDecoration(
                color: AppColors.greenColorScheme.primary.withOpacity(0.6),
                borderRadius: BorderRadius.circular(15),
              ),
              child: Column(
                children: [
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'ACTIVE SUBSCRIPTIONS',
                      style: Theme.of(context).textTheme.titleLarge!.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                      ),
                    ),
                  ),
                  SizedBox(height: 10),
                  Row(
                    children: [
                      Image.asset('assets/icons/shield-icon.png', width: 15),
                      SizedBox(width: 10),
                      Text(
                        'Gambling Blocker Plus',
                        style: Theme.of(context).textTheme.titleMedium!
                            .copyWith(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 15,
                            ),
                      ),
                      Spacer(),
                      ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          fixedSize: Size(100, 15),
                          padding: EdgeInsets.symmetric(
                            horizontal: 0,
                            vertical: 0,
                          ),
                          backgroundColor: AppColors.greenColorScheme.primary,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(5),
                          ),
                        ),
                        child: Text(
                          'Manage',
                          style: Theme.of(context).textTheme.titleMedium!
                              .copyWith(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 15,
                              ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 15),
                  Container(color: Colors.white, height: 1),
                  SizedBox(height: 15),
                  Row(
                    children: [
                      Image.asset('assets/icons/lightbulb-icon.png', width: 15),
                      SizedBox(width: 10),
                      Text(
                        'Progress Tracker Pro',
                        style: Theme.of(context).textTheme.titleMedium!
                            .copyWith(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 15,
                            ),
                      ),
                      Spacer(),
                      ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          fixedSize: Size(100, 15),
                          padding: EdgeInsets.symmetric(
                            horizontal: 0,
                            vertical: 0,
                          ),
                          backgroundColor: AppColors.greenColorScheme.primary,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(5),
                          ),
                        ),
                        child: Text(
                          'Manage',
                          style: Theme.of(context).textTheme.titleMedium!
                              .copyWith(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 15,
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
              width: double.infinity,
              padding: EdgeInsets.all(30),
              decoration: BoxDecoration(
                color: AppColors.greenColorScheme.primary.withOpacity(0.6),
                borderRadius: BorderRadius.circular(15),
              ),
              child: Column(
                children: [
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'MODIFY SUBSCRIPTION',
                      style: Theme.of(context).textTheme.titleLarge!.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                      ),
                    ),
                  ),
                  SizedBox(height: 10),
                  Row(
                    children: [
                      Text(
                        'Receive Notifications',
                        style: Theme.of(context).textTheme.titleMedium!
                            .copyWith(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 15,
                            ),
                      ),
                      Spacer(),
                      FlutterSwitch(
                        width: 50,
                        height: 25,
                        toggleSize: 22,
                        value: isToggledReceiveNotifications,
                        borderRadius: 20,
                        padding: 2,
                        activeColor: AppColors.greenColorScheme.primary,
                        inactiveColor: AppColors.blueColorScheme.background,
                        toggleColor: Colors.white,
                        onToggle: (val) => setState(() => isToggledReceiveNotifications = val),
                      ),
                    ],
                  ),
                  SizedBox(height: 15),
                  Container(color: Colors.white, height: 1),
                  SizedBox(height: 15),
                  Row(
                    children: [
                      Text(
                        'Auto-renew',
                        style: Theme.of(context).textTheme.titleMedium!
                            .copyWith(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 15,
                            ),
                      ),
                      Spacer(),
                      FlutterSwitch(
                        width: 50,
                        height: 25,
                        toggleSize: 22,
                        value: isToggledAutoRenew,
                        borderRadius: 20,
                        padding: 2,
                        activeColor: AppColors.greenColorScheme.primary,
                        inactiveColor: AppColors.blueColorScheme.background,
                        toggleColor: Colors.white,
                        onToggle: (val) => setState(() => isToggledAutoRenew = val),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
