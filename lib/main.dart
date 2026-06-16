import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hesba/core/localization/manager/locale_cubit.dart';
import 'package:hesba/feature/onboarding/presentation/views/onboarding_view.dart';
import 'package:hesba/generated/l10n.dart';
import 'core/theme/app_theme.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

void main() {
  runApp(
    BlocProvider(
    create: (context) => LocaleCubit(),
    child: const HesbaApp(),
  ),);
}

class HesbaApp extends StatelessWidget {
  const HesbaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LocaleCubit, Locale>(
      builder: (context, currentLocale) {
    return MaterialApp(
      title: 'Hesba',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      locale: currentLocale,
      localizationsDelegates: const [
        S.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: S.delegate.supportedLocales,
      routes: {
        'OnboardingView': (context) => const OnboardingView(),
      },
      initialRoute: 'OnboardingView',

      );
      },
        );
  }
}
