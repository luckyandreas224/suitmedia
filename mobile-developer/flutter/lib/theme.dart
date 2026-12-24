import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

const primaryColor = Color(0xFF2B637B);
const textColor = Color(0xFF04021D);
const secondaryTextColor = Color(0xFF686777);
const borderColor = Color(0xFFE2E3E4);

final lightSystemBars = SystemUiOverlayStyle.dark.copyWith(
  systemNavigationBarColor: Colors.transparent,
  systemNavigationBarIconBrightness: Brightness.dark,
  systemNavigationBarContrastEnforced: false,
);

final appTheme = ThemeData(
  fontFamily: 'Poppins',
  colorScheme: ColorScheme.fromSeed(
    seedColor: primaryColor,
    primary: primaryColor,
    surface: Colors.white,
    onSurface: textColor,
  ),
  textTheme: const TextTheme(bodyMedium: TextStyle(letterSpacing: 0)),
  scaffoldBackgroundColor: Colors.white,
  appBarTheme: AppBarTheme(
    backgroundColor: Colors.white,
    surfaceTintColor: Colors.transparent,
    centerTitle: true,
    toolbarHeight: 51,
    shape: const Border(bottom: BorderSide(color: borderColor, width: 0.5)),
    systemOverlayStyle: lightSystemBars,
    titleTextStyle: const TextStyle(
      fontFamily: 'Poppins',
      fontSize: 18,
      fontWeight: FontWeight.w600,
      color: textColor,
    ),
  ),
  filledButtonTheme: FilledButtonThemeData(
    style: FilledButton.styleFrom(
      minimumSize: const Size.fromHeight(41),
      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      textStyle: const TextStyle(
        fontFamily: 'Poppins',
        fontSize: 14,
        fontWeight: FontWeight.w500,
      ),
    ),
  ),
);
