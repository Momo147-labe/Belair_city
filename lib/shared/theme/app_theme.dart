import 'package:flutter/material.dart';
import 'package:belair/core/utils/constants.dart';

final ThemeData lightTheme = ThemeData(
  primaryColor: AppColors.primary,
  scaffoldBackgroundColor: AppColors.backgroundLight,
  textTheme: const TextTheme(bodyMedium: TextStyle(color: AppColors.textLight)),
  buttonTheme: const ButtonThemeData(buttonColor: AppColors.primary),
);

final ThemeData darkTheme = ThemeData(
  primaryColor: AppColors.primary,
  scaffoldBackgroundColor: AppColors.backgroundDark,
  textTheme: const TextTheme(bodyMedium: TextStyle(color: AppColors.textDark)),
  buttonTheme: const ButtonThemeData(buttonColor: AppColors.primary),
);
