import 'package:material_ui/material_ui.dart';

/// Design tokens copied from the CampusConnect recording:
/// warm sand background, deep-navy primary, cream cards, terracotta accent.
class CampusColors {
  CampusColors._();

  static const background = Color(0xFFE8DCD2); // sand page background
  static const surface = Color(0xFFF7F4EC); // cream cards / fields
  static const surfaceTint = Color(0xFFEFE5DC); // nested cards, inactive chips
  static const navy = Color(0xFF062244); // primary buttons, hero, selected chips
  static const navyText = Color(0xFF0B1F3A); // headings
  static const terracotta = Color(0xFFA0502F); // links, accent text
  static const terracottaSoft = Color(0xFFE9CFC2); // accent chip fill
  static const outline = Color(0xFFD9A58F); // peach field borders
  static const hairline = Color(0xFFDDD0C5); // dividers / chip borders
  static const muted = Color(0xFF6E6A66); // secondary text
  static const onNavy = Color(0xFFFFFFFF);
  static const onNavyMuted = Color(0xFFC9D2DF);
}

class AppRadii {
  AppRadii._();
  static const card = 28.0;
  static const hero = 32.0;
  static const field = 22.0;
  static const pill = 999.0;
  static const sheet = 32.0;
}

class AppTheme {
  AppTheme._();

  /// Add "Plus Jakarta Sans" to pubspec.yaml fonts (or use google_fonts) to
  /// match the video exactly; falls back to the platform font otherwise.
  static const String fontFamily = 'PlusJakartaSans';

  static ThemeData get lightTheme {
    final scheme = ColorScheme.fromSeed(
      seedColor: CampusColors.navy,
      brightness: Brightness.light,
    ).copyWith(
      primary: CampusColors.navy,
      onPrimary: CampusColors.onNavy,
      secondary: CampusColors.terracotta,
      onSecondary: CampusColors.onNavy,
      surface: CampusColors.surface,
      onSurface: CampusColors.navyText,
      outline: CampusColors.outline,
    );

    OutlineInputBorder border(Color c, [double w = 1.2]) => OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadii.pill),
          borderSide: BorderSide(color: c, width: w),
        );

    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      fontFamily: fontFamily,
      scaffoldBackgroundColor: CampusColors.background,
      splashFactory: InkRipple.splashFactory,

      textTheme: const TextTheme(
        headlineLarge: TextStyle(fontSize: 30, fontWeight: FontWeight.w700, color: CampusColors.navyText, height: 1.15),
        headlineMedium: TextStyle(fontSize: 26, fontWeight: FontWeight.w700, color: CampusColors.navyText, height: 1.2),
        titleLarge: TextStyle(fontSize: 22, fontWeight: FontWeight.w700, color: CampusColors.navyText),
        titleMedium: TextStyle(fontSize: 17, fontWeight: FontWeight.w700, color: CampusColors.navyText),
        titleSmall: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: CampusColors.navyText),
        bodyLarge: TextStyle(fontSize: 15, color: CampusColors.navyText, height: 1.4),
        bodyMedium: TextStyle(fontSize: 13, color: CampusColors.muted, height: 1.45),
        bodySmall: TextStyle(fontSize: 11.5, color: CampusColors.muted),
        labelLarge: TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
        labelMedium: TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
      ),

      appBarTheme: const AppBarTheme(
        backgroundColor: CampusColors.background,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleTextStyle: TextStyle(
          fontFamily: fontFamily,
          fontSize: 24,
          fontWeight: FontWeight.w700,
          color: CampusColors.navyText,
        ),
        iconTheme: IconThemeData(color: CampusColors.navyText),
      ),

      cardTheme: CardThemeData(
        color: CampusColors.surface,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadii.card)),
      ),

      // Fully rounded navy buttons.
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: CampusColors.navy,
          foregroundColor: CampusColors.onNavy,
          minimumSize: const Size.fromHeight(52),
          shape: const StadiumBorder(),
          textStyle: const TextStyle(fontFamily: fontFamily, fontSize: 14, fontWeight: FontWeight.w700),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: CampusColors.navy,
          foregroundColor: CampusColors.onNavy,
          elevation: 4,
          shadowColor: CampusColors.navy.withValues(alpha: 0.35),
          minimumSize: const Size.fromHeight(52),
          shape: const StadiumBorder(),
          textStyle: const TextStyle(fontFamily: fontFamily, fontSize: 14, fontWeight: FontWeight.w700),
        ),
      ),
      // Soft sand "Reset / Cancel" button.
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          backgroundColor: CampusColors.surfaceTint,
          foregroundColor: CampusColors.navyText,
          side: BorderSide.none,
          minimumSize: const Size.fromHeight(52),
          shape: const StadiumBorder(),
          textStyle: const TextStyle(fontFamily: fontFamily, fontSize: 14, fontWeight: FontWeight.w700),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: CampusColors.terracotta,
          textStyle: const TextStyle(fontFamily: fontFamily, fontSize: 13, fontWeight: FontWeight.w700),
        ),
      ),

      // Pill fields with peach outline on cream.
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: CampusColors.surface,
        isDense: true,
        contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
        hintStyle: const TextStyle(color: CampusColors.muted, fontSize: 13.5),
        prefixIconColor: CampusColors.navyText,
        suffixIconColor: CampusColors.muted,
        border: border(CampusColors.outline),
        enabledBorder: border(CampusColors.outline),
        focusedBorder: border(CampusColors.navy, 1.6),
        errorBorder: border(Colors.red.shade700),
        focusedErrorBorder: border(Colors.red.shade700, 1.6),
      ),

      chipTheme: ChipThemeData(
        backgroundColor: CampusColors.surface,
        selectedColor: CampusColors.navy,
        side: const BorderSide(color: CampusColors.hairline),
        shape: const StadiumBorder(),
        showCheckmark: false,
        labelStyle: const TextStyle(fontFamily: fontFamily, fontSize: 12.5, fontWeight: FontWeight.w600, color: CampusColors.navyText),
        secondaryLabelStyle: const TextStyle(fontFamily: fontFamily, fontSize: 12.5, fontWeight: FontWeight.w600, color: CampusColors.onNavy),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      ),

      dialogTheme: DialogThemeData(
        backgroundColor: CampusColors.surface,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadii.sheet)),
      ),
      bottomSheetTheme: const BottomSheetThemeData(
        backgroundColor: CampusColors.surface,
        surfaceTintColor: Colors.transparent,
        showDragHandle: false,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(AppRadii.sheet)),
        ),
      ),

      // Floating pill-ish bottom nav: sand background, navy selected circle.
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: CampusColors.background,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        height: 72,
        indicatorColor: CampusColors.terracottaSoft,
        labelTextStyle: WidgetStateProperty.resolveWith((s) => TextStyle(
              fontFamily: fontFamily,
              fontSize: 11,
              fontWeight: s.contains(WidgetState.selected) ? FontWeight.w700 : FontWeight.w500,
              color: s.contains(WidgetState.selected) ? CampusColors.navyText : CampusColors.muted,
            )),
        iconTheme: WidgetStateProperty.resolveWith((s) => IconThemeData(
              size: 24,
              color: s.contains(WidgetState.selected) ? CampusColors.navy : CampusColors.muted,
            )),
      ),

      switchTheme: SwitchThemeData(
        thumbColor: const WidgetStatePropertyAll(Colors.white),
        trackColor: WidgetStateProperty.resolveWith(
          (s) => s.contains(WidgetState.selected) ? CampusColors.navy : CampusColors.hairline,
        ),
        trackOutlineColor: const WidgetStatePropertyAll(Colors.transparent),
      ),

      progressIndicatorTheme: const ProgressIndicatorThemeData(
        color: CampusColors.navy,
        linearTrackColor: CampusColors.hairline,
      ),
      dividerTheme: const DividerThemeData(color: CampusColors.hairline, thickness: 1),
    );
  }
}
