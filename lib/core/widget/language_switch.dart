import 'package:animated_toggle_switch/animated_toggle_switch.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:hesba/core/assets/app_asstes.dart';
import 'package:hesba/core/localization/manager/locale_cubit.dart';

class LanguageSwitch extends StatelessWidget {
  const LanguageSwitch({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LocaleCubit, Locale>(
      builder: (context, currentLocale) {
        return AnimatedToggleSwitch<String>.rolling(
          // spacing: 20.0,
          height: 30,
          indicatorSize: Size.fromRadius(15),
          current: currentLocale.languageCode,
          values: const ["en", "ar"],
          iconBuilder: (value, selected) {
            if (value == "en") {
             return SvgPicture.asset(AppAsstes.LR,width: 20,);
            } else {
              return SvgPicture.asset(AppAsstes.EG,width: 20,);
            }
          },

          onChanged: (newLangCode) {
            context.read<LocaleCubit>().changeLanguage(newLangCode);
          },

          styleBuilder: (i) => ToggleStyle(
            indicatorColor: Theme.of(context).colorScheme.primary,
          ),
          style: ToggleStyle(
            borderColor: Theme.of(context).colorScheme.primary,
            backgroundColor: Theme.of(context).scaffoldBackgroundColor,
          ),
        );
      },
    );
  }
}