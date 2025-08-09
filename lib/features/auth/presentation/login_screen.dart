import 'package:flutter/material.dart';

// App Themes
import 'package:betban/core/themes/constants/app_colors.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() {
    return _LoginScreenState();
  }
}

class _LoginScreenState extends State<LoginScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _obscure = true;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final keyboardSpace = MediaQuery.of(context).viewInsets.bottom;
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Stack(
        children: [
          // Stack 1
          Positioned.fill(
            child: Container(
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage('assets/images/login-screen-background.png'),
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),

          // Stack 2
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 50),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Text
                Center(
                  child: IntrinsicWidth(
                    child: Column(
                      children: [
                        Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            'A Better Path',
                            style: Theme.of(context).textTheme.titleSmall!
                                .copyWith(
                                  color: Colors.white,
                                  fontSize: 20,
                                  fontWeight: FontWeight.w100,
                                  height: 1.0,
                                ),
                          ),
                        ),
                        Text(
                          'Starts Here',
                          style: Theme.of(context).textTheme.titleLarge!.copyWith(
                            color: Colors.white,
                            fontSize: 50,
                            fontWeight: FontWeight.w900,
                            height: 1.0,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
            
                const SizedBox(height: 30),
            
                // Email Field
                TextFormField(
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodyMedium!,
                  decoration: const InputDecoration(hintText: 'Email'),
                ),
            
                const SizedBox(height: 20),
            
                // Password Field
                TextFormField(
                  textAlign: TextAlign.center,
                  obscureText: _obscure,
                  obscuringCharacter: '*',
                  style: Theme.of(context).textTheme.bodyMedium!,
                  decoration: InputDecoration(
                    hintText: 'Password',
                    prefixIcon: const Opacity(
                      opacity: 0.0,
                      child: Icon(Icons.visibility),
                    ),
                    suffixIcon: IconButton(
                      icon: Icon(
                        _obscure ? Icons.visibility_off : Icons.visibility,
                      ),
                      onPressed: () {
                        setState(() {
                          _obscure = !_obscure;
                        });
                      },
                      color: Colors.white,
                    ),
                  ),
                ),
            
                const SizedBox(height: 20),
            
                // Start Button
                ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.blueColorScheme.background
                        .withOpacity(0.5),
                  ),
                  child: Text('START'),
                ),
            
                const SizedBox(height: 20),
            
                // Text + Text Link
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'Don\'t have an account? ',
                      style: Theme.of(context).textTheme.titleSmall!.copyWith(
                        color: Colors.black.withOpacity(0.5),
                        fontWeight: FontWeight.w400,
                        fontSize: 15,
                      ),
                    ),
                    TextButton(
                      onPressed: () {},
            
                      style: TextButton.styleFrom(
                        padding: EdgeInsets.zero,
                        minimumSize: Size(0, 0),
                        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        // splashFactory: NoSplash.splashFactory,
                      ),
                      child: Text(
                        'SIGN UP',
                        style: Theme.of(context).textTheme.titleSmall!.copyWith(
                          color: Colors.black.withOpacity(0.5),
                          fontWeight: FontWeight.w400,
                          fontSize: 15,
                          fontStyle: FontStyle.italic,
                          decoration: TextDecoration.underline,
                          decorationColor: Colors.black.withOpacity(0.2),
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: keyboardSpace / 2),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
