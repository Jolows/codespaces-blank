import 'package:flutter/material.dart';

// App Theme
import 'package:betban/core/themes/constants/app_colors.dart';

class AppBlockConfirmationScreen extends StatelessWidget {
  const AppBlockConfirmationScreen({super.key});

  @override
  Widget build(context) {
    return Scaffold(
      body: Container(
        padding: EdgeInsets.symmetric(horizontal: 30),
        width: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage(
              'assets/images/app-block-confirmation-screen-background.png',
            ),
            fit: BoxFit.cover,
          ),
        ),
        child: Center(
          child: IntrinsicHeight(
            child: Stack(
              alignment: Alignment.center,
              children: [
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(height: 100),
                    Container(
                      width: double.infinity,
                      padding: EdgeInsets.fromLTRB(50, 100, 50, 50),
                      decoration: BoxDecoration(
                        color: Colors.black.withOpacity(0.3),
                        border: Border.all(color: Colors.white),
                        borderRadius: BorderRadius.circular(15),
                      ),

                      child: Column(
                        children: [
                          Text(
                            'WELL DONE!',
                            style: Theme.of(context).textTheme.titleLarge!
                                .copyWith(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 30,
                                ),
                          ),
                          SizedBox(height: 15),
                          Text(
                            'By blocking the app, you\'re not only saving yourself from addiction, but you\'re also protecting your family and loved ones — and helping others break free from gambling apps.',
                            softWrap: true,
                            style: Theme.of(context).textTheme.titleSmall!
                                .copyWith(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w600,
                                  fontSize: 15,
                                ),
                            textAlign: TextAlign.center,
                          ),
                          SizedBox(height: 50),
                          Container(
                            padding: EdgeInsets.symmetric(horizontal: 40),
                            child: Center(
                              child: ElevatedButton(
                                onPressed: () {},
                                style: ElevatedButton.styleFrom(
                                  fixedSize: Size(350, 55),
                                  padding: EdgeInsets.symmetric(vertical: 16, horizontal: 24),
                                  backgroundColor:
                                      AppColors.greenColorScheme.primary,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(5),
                                  ),
                                ),
                                child: Text(
                                  'CLOSE',
                                  style: Theme.of(context).textTheme.bodySmall!
                                      .copyWith(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 18,
                                      ),
                                ),
                              ),
                            ),
                          ),
                          SizedBox(height: 10),
                          Text(
                            'One of our technical team members will review this blocking request within 24 hours.',
                            style: Theme.of(context).textTheme.titleSmall!
                                .copyWith(
                                  color: Colors.white.withOpacity(0.8),
                                  fontWeight: FontWeight.normal,
                                  fontSize: 15,
                                ),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                Positioned(
                  top: 25,
                  child: Align(
                    alignment: Alignment.topCenter,
                    child: Image.asset(
                      'assets/images/thumbs-up.png',
                      width: 150,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
