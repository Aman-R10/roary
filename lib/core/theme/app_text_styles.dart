import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTextStyles {
  AppTextStyles._();

  // ------------------------------------------
  // FONT SWITCH: change fonts here only
  // ------------------------------------------
  static TextStyle _display({
    required double size,
    FontWeight weight = FontWeight.w600,
    double? height,
    double? letterSpacing,
  }) => GoogleFonts.poppins(
    fontSize: size,
    fontWeight: weight,
    height: height,
    letterSpacing: letterSpacing,
  );

  static TextStyle _body({
    required double size,
    FontWeight weight = FontWeight.w600,
    double? height,
    double? letterSpacing,
  }) => GoogleFonts.nunito(
    fontSize: size,
    fontWeight: weight,
    height: height,
    letterSpacing: letterSpacing,
  );

  // ------------------------------------------
  // NAMED STYLES (used by widgets)
  // ------------------------------------------
  static final TextStyle logo = _display(
    size: 34,
    weight: FontWeight.w700,
    height: 1.0,
    letterSpacing: -1,
  );
  static final TextStyle streakLabel = _body(
    size: 13,
    weight: FontWeight.w600,
    height: 1.4,
  );
  static final TextStyle countdownCaption = _body(
    size: 16,
    weight: FontWeight.w500,
    height: 1.2,
  );
  static final TextStyle countdownNumber = _display(
    size: 40,
    weight: FontWeight.w700,
    height: 1.0,
    letterSpacing: -1,
  );
  static final TextStyle countdownUnit = _display(
    size: 22,
    weight: FontWeight.w600,
    height: 1.0,
  );

  static final TextStyle sectionTitle = _display(
    size: 22,
    weight: FontWeight.w600,
    height: 1.1,
    letterSpacing: -0.3,
  );

  static final TextStyle alarmTime = _display(
    size: 30,
    weight: FontWeight.w700,
    height: 1.1,
    letterSpacing: -0.5,
  );
  static final TextStyle alarmMeridiem = _display(
    size: 17,
    weight: FontWeight.w600,
    height: 1.1,
  );
  static final TextStyle alarmDays = _body(
    size: 13,
    weight: FontWeight.w500,
    height: 1.2,
  );

  static final TextStyle chipLabel = _body(
    size: 14,
    weight: FontWeight.w600,
    height: 1.1,
  );
  static final TextStyle navLabel = _body(
    size: 11.5,
    weight: FontWeight.w500,
    height: 1.1,
    letterSpacing: 0.2,
  );

  static final TextStyle heroPill = _body(
    size: 13,
    weight: FontWeight.w600,
    height: 1.1,
  );

  static final TextStyle pageTitle = _display(
    size: 30,
    weight: FontWeight.w700,
    height: 1.1,
    letterSpacing: -0.8,
  );
  static final TextStyle pageSubtitle = _body(
    size: 14,
    weight: FontWeight.w500,
    height: 1.2,
  );

  static final TextStyle streakCardLabel = _body(
    size: 14,
    weight: FontWeight.w600,
    height: 1.2,
  );
  static final TextStyle streakCardValue = _display(
    size: 34,
    weight: FontWeight.w700,
    height: 1.1,
    letterSpacing: -0.8,
  );
  static final TextStyle streakCardBestValue = _display(
    size: 26,
    weight: FontWeight.w700,
    height: 1.1,
    letterSpacing: -0.5,
  );

  static final TextStyle streakCardUnit = _display(
    size: 22,
    weight: FontWeight.w600,
    height: 1.0,
  );

  static final TextStyle streakCardBest = _body(
    size: 14,
    weight: FontWeight.w600,
    height: 1.2,
  );

  static final TextStyle buttonLabel = _body(
    size: 13,
    weight: FontWeight.w700,
    height: 1.1,
  );

  static final TextStyle cardTitle = _display(
    size: 18,
    weight: FontWeight.w600,
    height: 1.2,
  );

  static final TextStyle trendBigValue = _display(
    size: 44,
    weight: FontWeight.w700,
    height: 1.0,
    letterSpacing: -1,
  );

  static final TextStyle trendCaption = _body(
    size: 13,
    weight: FontWeight.w500,
    height: 1.2,
  );

  static final TextStyle trendLine = _body(
    size: 16,
    weight: FontWeight.w700,
    height: 1.2,
  );

  static final TextStyle dayLabel = _body(
    size: 12,
    weight: FontWeight.w500,
    height: 1.2,
  );

  static final TextStyle statValue = _display(
    size: 24,
    weight: FontWeight.w700,
    height: 1.1,
    letterSpacing: -0.5,
  );

  static final TextStyle statLabel = _body(
    size: 12,
    weight: FontWeight.w500,
    height: 1.2,
  );

  static final TextStyle settingsSectionTitle = _display(
    size: 18,
    weight: FontWeight.w600,
    height: 1.2,
  );
  static final TextStyle settingsRowLabel = _body(
    size: 15,
    weight: FontWeight.w600,
    height: 1.2,
  );
  static final TextStyle settingsRowValue = _body(
    size: 14,
    weight: FontWeight.w500,
    height: 1.2,
  );
  static final TextStyle promoTitle = _display(
    size: 17,
    weight: FontWeight.w600,
    height: 1.2,
  );
  static final TextStyle promoSubtitle = _body(
    size: 13,
    weight: FontWeight.w500,
    height: 1.2,
  );
  static final TextStyle wheelNumber = _display(
    size: 32,
    weight: FontWeight.w700,
    height: 1.0,
    letterSpacing: -0.5,
  );
  static final TextStyle wheelPeriod = _display(
    size: 24,
    weight: FontWeight.w600,
    height: 1.0,
  );
  static final TextStyle saveLabel = _display(
    size: 18,
    weight: FontWeight.w600,
    height: 1.1,
  );
  static final TextStyle segmentLabel = _body(
    size: 15,
    weight: FontWeight.w700,
    height: 1.1,
  );
  static final TextStyle dayChip = _body(
    size: 14,
    weight: FontWeight.w700,
    height: 1.0,
  );
  static final TextStyle quickValue = _display(
    size: 56,
    weight: FontWeight.w700,
    height: 1.0,
    letterSpacing: -1,
  );
  static final TextStyle quickButton = _body(
    size: 17,
    weight: FontWeight.w700,
    height: 1.1,
  );

  static final TextStyle wheelItem = _display(
    size: 22,
    weight: FontWeight.w500,
    height: 1.0,
  );

  // ------------------------------------------
  // MATERIAL TEXT THEME (fallback for plain Text widgets)
  // ------------------------------------------
  static TextTheme textTheme({
    required Color primary,
    required Color secondary,
  }) {
    return TextTheme(
      headlineLarge: _display(size: 32, weight: FontWeight.w700),
      headlineMedium: _display(size: 28, weight: FontWeight.w700),
      titleLarge: _display(size: 22, weight: FontWeight.w600),
      titleMedium: _body(size: 16, weight: FontWeight.w700),
      titleSmall: _body(size: 14, weight: FontWeight.w700),
      bodyLarge: _body(size: 16, weight: FontWeight.w600),
      bodyMedium: _body(size: 14, weight: FontWeight.w600),
      bodySmall: _body(size: 12, weight: FontWeight.w600),
      labelLarge: _body(size: 14, weight: FontWeight.w700),
    ).apply(bodyColor: primary, displayColor: primary);
  }
}
