// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'intl/messages_all.dart';

// **************************************************************************
// Generator: Flutter Intl IDE plugin
// Made by Localizely
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, lines_longer_than_80_chars
// ignore_for_file: join_return_with_assignment, prefer_final_in_for_each
// ignore_for_file: avoid_redundant_argument_values, avoid_escaping_inner_quotes

class S {
  S();

  static S? _current;

  static S get current {
    assert(
      _current != null,
      'No instance of S was loaded. Try to initialize the S delegate before accessing S.current.',
    );
    return _current!;
  }

  static const AppLocalizationDelegate delegate = AppLocalizationDelegate();

  static Future<S> load(Locale locale) {
    final name = (locale.countryCode?.isEmpty ?? false)
        ? locale.languageCode
        : locale.toString();
    final localeName = Intl.canonicalizedLocale(name);
    return initializeMessages(localeName).then((_) {
      Intl.defaultLocale = localeName;
      final instance = S();
      S._current = instance;

      return instance;
    });
  }

  static S of(BuildContext context) {
    final instance = S.maybeOf(context);
    assert(
      instance != null,
      'No instance of S present in the widget tree. Did you add S.delegate in localizationsDelegates?',
    );
    return instance!;
  }

  static S? maybeOf(BuildContext context) {
    return Localizations.of<S>(context, S);
  }

  /// `Master Your Income`
  String get onboarding_title_1 {
    return Intl.message(
      'Master Your Income',
      name: 'onboarding_title_1',
      desc: '',
      args: [],
    );
  }

  /// `Track every source of income, from your main salary to side gigs, effortlessly in one place.`
  String get onboarding_desc_1 {
    return Intl.message(
      'Track every source of income, from your main salary to side gigs, effortlessly in one place.',
      name: 'onboarding_desc_1',
      desc: '',
      args: [],
    );
  }

  /// `Smart Spending, No Stress`
  String get onboarding_title_2 {
    return Intl.message(
      'Smart Spending, No Stress',
      name: 'onboarding_title_2',
      desc: '',
      args: [],
    );
  }

  /// `Log your expenses, track your bills, and manage your daily budget.`
  String get onboarding_desc_2 {
    return Intl.message(
      'Log your expenses, track your bills, and manage your daily budget.',
      name: 'onboarding_desc_2',
      desc: '',
      args: [],
    );
  }

  /// `Clear Insights, Better Decisions`
  String get onboarding_title_3 {
    return Intl.message(
      'Clear Insights, Better Decisions',
      name: 'onboarding_title_3',
      desc: '',
      args: [],
    );
  }

  /// `Get analytics and simplified reports that guide you toward a better financial future.`
  String get onboarding_desc_3 {
    return Intl.message(
      'Get analytics and simplified reports that guide you toward a better financial future.',
      name: 'onboarding_desc_3',
      desc: '',
      args: [],
    );
  }

  /// `Next`
  String get next {
    return Intl.message('Next', name: 'next', desc: '', args: []);
  }

  /// `Get Started`
  String get get_started {
    return Intl.message('Get Started', name: 'get_started', desc: '', args: []);
  }

  /// `Skip`
  String get skip {
    return Intl.message('Skip', name: 'skip', desc: '', args: []);
  }

  /// `Enter your phone number`
  String get enter_your_phone_number {
    return Intl.message(
      'Enter your phone number',
      name: 'enter_your_phone_number',
      desc: '',
      args: [],
    );
  }

  /// `Phone Number`
  String get phone_number {
    return Intl.message(
      'Phone Number',
      name: 'phone_number',
      desc: '',
      args: [],
    );
  }

  /// `Send OTP`
  String get send_otp {
    return Intl.message('Send OTP', name: 'send_otp', desc: '', args: []);
  }

  /// `Login`
  String get login {
    return Intl.message('Login', name: 'login', desc: '', args: []);
  }

  /// `Register`
  String get register {
    return Intl.message('Register', name: 'register', desc: '', args: []);
  }

  /// `Create Account`
  String get create_account {
    return Intl.message(
      'Create Account',
      name: 'create_account',
      desc: '',
      args: [],
    );
  }

  /// `Forgot Password`
  String get forget_password_title {
    return Intl.message(
      'Forgot Password',
      name: 'forget_password_title',
      desc: '',
      args: [],
    );
  }

  /// `Forgot Password?`
  String get forget_password_question {
    return Intl.message(
      'Forgot Password?',
      name: 'forget_password_question',
      desc: '',
      args: [],
    );
  }

  /// `Reset Password`
  String get reset_password {
    return Intl.message(
      'Reset Password',
      name: 'reset_password',
      desc: '',
      args: [],
    );
  }

  /// `Already Have Account ?`
  String get already_have_account {
    return Intl.message(
      'Already Have Account ?',
      name: 'already_have_account',
      desc: '',
      args: [],
    );
  }

  /// `Don't Have Account ?`
  String get dont_have_account {
    return Intl.message(
      'Don\'t Have Account ?',
      name: 'dont_have_account',
      desc: '',
      args: [],
    );
  }

  /// `Or`
  String get or {
    return Intl.message('Or', name: 'or', desc: '', args: []);
  }

  /// `Login With Google`
  String get login_with_google {
    return Intl.message(
      'Login With Google',
      name: 'login_with_google',
      desc: '',
      args: [],
    );
  }

  /// `Name`
  String get name {
    return Intl.message('Name', name: 'name', desc: '', args: []);
  }

  /// `Email`
  String get email {
    return Intl.message('Email', name: 'email', desc: '', args: []);
  }

  /// `Password`
  String get password {
    return Intl.message('Password', name: 'password', desc: '', args: []);
  }

  /// `Re Password`
  String get re_password {
    return Intl.message('Re Password', name: 're_password', desc: '', args: []);
  }

  /// `Enter your email`
  String get enter_your_email {
    return Intl.message(
      'Enter your email',
      name: 'enter_your_email',
      desc: '',
      args: [],
    );
  }

  /// `Please enter your email`
  String get email_validation_empty {
    return Intl.message(
      'Please enter your email',
      name: 'email_validation_empty',
      desc: '',
      args: [],
    );
  }

  /// `Invalid email address`
  String get email_validation_invalid {
    return Intl.message(
      'Invalid email address',
      name: 'email_validation_invalid',
      desc: '',
      args: [],
    );
  }

  /// `Please enter your password`
  String get password_validation_empty {
    return Intl.message(
      'Please enter your password',
      name: 'password_validation_empty',
      desc: '',
      args: [],
    );
  }

  /// `Password must be at least 6 characters`
  String get password_validation_short {
    return Intl.message(
      'Password must be at least 6 characters',
      name: 'password_validation_short',
      desc: '',
      args: [],
    );
  }

  /// `Passwords do not match`
  String get re_password_validation_mismatch {
    return Intl.message(
      'Passwords do not match',
      name: 're_password_validation_mismatch',
      desc: '',
      args: [],
    );
  }

  /// `Please enter your name`
  String get name_validation_empty {
    return Intl.message(
      'Please enter your name',
      name: 'name_validation_empty',
      desc: '',
      args: [],
    );
  }

  /// `A reset link has been sent to your email`
  String get reset_link_sent {
    return Intl.message(
      'A reset link has been sent to your email',
      name: 'reset_link_sent',
      desc: '',
      args: [],
    );
  }

  /// `Invalid email or password.`
  String get invalid_email_or_password {
    return Intl.message(
      'Invalid email or password.',
      name: 'invalid_email_or_password',
      desc: '',
      args: [],
    );
  }

  /// `This user account has been disabled.`
  String get user_disabled {
    return Intl.message(
      'This user account has been disabled.',
      name: 'user_disabled',
      desc: '',
      args: [],
    );
  }

  /// `Login failed, please try again later.`
  String get login_failed {
    return Intl.message(
      'Login failed, please try again later.',
      name: 'login_failed',
      desc: '',
      args: [],
    );
  }

  /// `An unexpected error occurred, please try again later.`
  String get unknownError {
    return Intl.message(
      'An unexpected error occurred, please try again later.',
      name: 'unknownError',
      desc: '',
      args: [],
    );
  }

  /// `An account already exists with the same email address but different sign-in credentials.`
  String get accountExistsWithDifferentCredential {
    return Intl.message(
      'An account already exists with the same email address but different sign-in credentials.',
      name: 'accountExistsWithDifferentCredential',
      desc: '',
      args: [],
    );
  }
}

class AppLocalizationDelegate extends LocalizationsDelegate<S> {
  const AppLocalizationDelegate();

  List<Locale> get supportedLocales {
    return const <Locale>[
      Locale.fromSubtags(languageCode: 'en'),
      Locale.fromSubtags(languageCode: 'ar'),
    ];
  }

  @override
  bool isSupported(Locale locale) => _isSupported(locale);
  @override
  Future<S> load(Locale locale) => S.load(locale);
  @override
  bool shouldReload(AppLocalizationDelegate old) => false;

  bool _isSupported(Locale locale) {
    for (var supportedLocale in supportedLocales) {
      if (supportedLocale.languageCode == locale.languageCode) {
        return true;
      }
    }
    return false;
  }
}
