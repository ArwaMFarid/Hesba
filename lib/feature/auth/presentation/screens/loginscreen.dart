import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:hesba/core/assets/app_asstes.dart';
import 'package:hesba/core/widget/language_switch.dart';
import 'package:hesba/feature/auth/presentation/screens/forgetpassword.dart';
import 'package:hesba/feature/auth/presentation/screens/register.dart';

import '../../../../generated/l10n.dart';
import '../data/auth_service.dart';

class LoginScreen extends StatefulWidget {
  static const String routeName = 'LoginScreen';
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool _isLoading = false;
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _isPasswordObscured = true;
  final AuthService _authService = AuthService();


  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 20),


                Center(
                    child: Image.asset(AppAsstes.logo)
                ),

                const SizedBox(height: 20),

                // Email Field
                TextFormField(
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                  decoration: InputDecoration(
                    hintText: S.of(context).enter_your_email,
                    prefixIcon: Icon(Icons.email_outlined),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return S.of(context).enter_your_email;
                    }
                    if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(value)) {
                      return S.of(context).email_validation_invalid;
                    }
                    return null;
                  },
                ),

                const SizedBox(height: 16),

                // Password Field
                TextFormField(
                  controller: _passwordController,
                  obscureText: _isPasswordObscured,
                  decoration: InputDecoration(
                    hintText: S.of(context).password,
                    prefixIcon: const Icon(Icons.lock_outline),
                    suffixIcon: IconButton(
                      icon: Icon(
                        _isPasswordObscured
                            ? Icons.visibility_off_outlined
                            : Icons.visibility_outlined,
                      ),
                      onPressed: () {
                        setState(() {
                          _isPasswordObscured = !_isPasswordObscured;
                        });
                      },
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return S.of(context).password_validation_empty;
                    }
                    return null;
                  },
                ),

                // Forget Password Link
                Align(
                  alignment: Localizations.localeOf(context).languageCode == 'ar'? Alignment.centerLeft: Alignment.centerRight,
                  child: TextButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const ForgetPasswordScreen(),
                        ),
                      );
                    },
                    child: Text(
                      S.of(context).forget_password_question,
                      style: TextStyle(
                        fontStyle: FontStyle.italic,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 12),

                ElevatedButton(
                  onPressed: _isLoading
                      ? null
                      : () async {
                    if (_formKey.currentState!.validate()) {
                      setState(() {
                        _isLoading = true;
                      });

                      try {
                        await _authService.signInUser(
                          email: _emailController.text,
                          password: _passwordController.text,
                        );

                        if (context.mounted) {
                          print("Hello");
                        }
                      } catch (errorCode) {
                        if (context.mounted) {
                          String message;
                          switch (errorCode) {
                            case 'user-not-found':
                            case 'wrong-password':
                            case 'invalid-credential':
                              message = S.of(context).invalid_email_or_password;
                              break;
                            case 'user-disabled':
                              message = S.of(context).user_disabled;
                              break;
                            default:
                              message = S.of(context).login_failed;
                          }

                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text(message)),
                          );
                        }
                      } finally {
                        if (context.mounted) {
                          setState(() {
                            _isLoading = false;
                          });
                        }
                      }
                    }
                  },
                  child: _isLoading
                      ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: Colors.white,
                    ),
                  )
                      : Text(S.of(context).login),
                ),

                const SizedBox(height: 20),

                // Don't Have Account Link
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      S.of(context).dont_have_account,
                      style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
                    ),
                    const SizedBox(width: 4),
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const RegisterScreen(),
                          ),
                        );
                      },
                      child: Text(
                        S.of(context).create_account,
                        style: TextStyle(
                          color: theme.colorScheme.primary,
                          fontWeight: FontWeight.bold,
                          fontStyle: FontStyle.italic,
                          decoration: TextDecoration.underline,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                // Divider Or
                Row(
                  children: [
                    Expanded(child: Divider(color: theme.colorScheme.primary.withOpacity(0.4))),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Text(
                        'Or',
                        style: TextStyle(color: theme.colorScheme.primary),
                      ),
                    ),
                    Expanded(child: Divider(color: theme.colorScheme.primary.withOpacity(0.4))),
                  ],
                ),

                const SizedBox(height: 20),

                // Login With Google Button
                OutlinedButton(
                  onPressed: () async {
                    final userCredential = await _authService.signInWithGoogle();

                    if (userCredential != null) {
                      print("Welcome: ${userCredential.user?.displayName}");

                      if (context.mounted) {
                        Navigator.of(context).pushReplacementNamed('/home');
                      }
                    } else {
                      print("Sign in canceled or failed.");
                    }
                  },
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size(double.infinity, 56),
                    side: BorderSide(color: theme.colorScheme.primary, width: 1.5),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(200),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SvgPicture.asset(
                        AppAsstes.google,
                      ),
                      const SizedBox(width: 12),
                      Text(
                        S.of(context).login_with_google,
                        style: TextStyle(
                          fontSize: 16,
                          color: theme.colorScheme.primary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 30),

                // Language Switcher
                const LanguageSwitch(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}