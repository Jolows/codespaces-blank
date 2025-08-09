import 'package:flutter/material.dart';

// App Themes
import 'package:betban/core/themes/constants/app_colors.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() {
    return _SignUpScreenState();
  }
}

class _SignUpScreenState extends State<SignUpScreen> {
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
  Widget build(context) {
    final _keyboardSpace = MediaQuery.of(context).viewInsets.bottom;
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Stack(
        children: [
          // Stack 1
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                color: AppColors.blueColorScheme.background,
              ),
            ),
          ),

          // Stack 2
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 50),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // Text
                Text(
                  'You\'re here because you\'re ready for change.',
                  softWrap: true,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.titleMedium!.copyWith(
                    color: Colors.white,
                    fontSize: 20,
                  ),
                ),

                SizedBox(height: 30),

                // Full Name Field
                TextField(
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodyMedium!,
                  decoration: const InputDecoration(hintText: 'Full Name'),
                ),

                SizedBox(height: 20),

                // Email Field
                TextField(
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodyMedium!,
                  decoration: const InputDecoration(hintText: 'Email'),
                ),

                SizedBox(height: 20),

                // Password Field
                TextField(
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

                SizedBox(height: 20),

                // SIGN UP Button
                ElevatedButton(onPressed: () {}, child: Text('SIGN UP')),

                SizedBox(height: _keyboardSpace / 2),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
