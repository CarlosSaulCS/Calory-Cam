import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

final appThemeProvider = Provider<ThemeData>((ref) {
  final baseScheme = ColorScheme.fromSeed(seedColor: const Color(0xFF35B289));
  return _buildTheme(baseScheme, Brightness.light);
});

final appDarkThemeProvider = Provider<ThemeData>((ref) {
  final baseScheme = ColorScheme.fromSeed(
    seedColor: const Color(0xFF35B289),
    brightness: Brightness.dark,
  );
  return _buildTheme(baseScheme, Brightness.dark);
});

ThemeData _buildTheme(ColorScheme scheme, Brightness brightness) {
  final baseTextTheme = brightness == Brightness.dark
      ? ThemeData.dark().textTheme
      : ThemeData.light().textTheme;
  final textTheme = GoogleFonts.interTextTheme(baseTextTheme).apply(
    bodyColor: scheme.onSurface,
    displayColor: scheme.onSurface,
  );

  final refinedTextTheme = textTheme.copyWith(
    displayLarge: textTheme.displayLarge?.copyWith(
      fontWeight: FontWeight.w600,
      letterSpacing: -1.2,
    ),
    displayMedium: textTheme.displayMedium?.copyWith(
      fontWeight: FontWeight.w600,
      letterSpacing: -1.1,
    ),
    headlineSmall: textTheme.headlineSmall?.copyWith(
      fontWeight: FontWeight.w600,
      letterSpacing: -0.4,
    ),
    titleLarge: textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w600),
    titleMedium: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
    titleSmall: textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600),
    bodyLarge: textTheme.bodyLarge?.copyWith(height: 1.5),
    bodyMedium: textTheme.bodyMedium?.copyWith(height: 1.5),
    labelLarge: textTheme.labelLarge?.copyWith(
      fontWeight: FontWeight.w600,
      letterSpacing: 0.2,
    ),
    labelMedium: textTheme.labelMedium?.copyWith(fontWeight: FontWeight.w600),
  );

  final baseButtonShape = RoundedRectangleBorder(borderRadius: BorderRadius.circular(18));
  final baseButtonPadding = const EdgeInsets.symmetric(horizontal: 24, vertical: 16);
  final baseButtonTextStyle = refinedTextTheme.labelLarge;

  final elevatedButtonStyle = ElevatedButton.styleFrom(
    foregroundColor: scheme.onPrimary,
    backgroundColor: scheme.primary,
    minimumSize: const Size.fromHeight(48),
    padding: baseButtonPadding,
    elevation: 0,
    textStyle: baseButtonTextStyle,
    shape: baseButtonShape,
  );

  final filledButtonStyle = FilledButton.styleFrom(
    foregroundColor: scheme.onPrimary,
    backgroundColor: scheme.primary,
    minimumSize: const Size.fromHeight(48),
    padding: baseButtonPadding,
    textStyle: baseButtonTextStyle,
    shape: baseButtonShape,
  );

  final outlinedButtonStyle = OutlinedButton.styleFrom(
    foregroundColor: scheme.primary,
    backgroundColor: Colors.transparent,
    minimumSize: const Size.fromHeight(48),
    padding: baseButtonPadding,
    textStyle: baseButtonTextStyle,
    shape: baseButtonShape,
    side: BorderSide(color: scheme.outlineVariant),
  );

  return ThemeData(
    useMaterial3: true,
    colorScheme: scheme,
    brightness: brightness,
    textTheme: refinedTextTheme,
    appBarTheme: AppBarTheme(
      backgroundColor: scheme.surface,
  foregroundColor: scheme.onSurface,
      elevation: 0,
      centerTitle: true,
    ),
    scaffoldBackgroundColor: scheme.surface,
    cardTheme: CardThemeData(
      color: scheme.surface,
      margin: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
      elevation: 0,
      surfaceTintColor: Colors.transparent,
      clipBehavior: Clip.antiAlias,
      shadowColor: Colors.transparent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: BorderSide(color: scheme.outlineVariant),
      ),
    ),
    listTileTheme: ListTileThemeData(
      iconColor: scheme.primary,
      textColor: scheme.onSurface,
      tileColor: scheme.surface,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
    ),
    iconTheme: IconThemeData(color: scheme.onSurfaceVariant),
    filledButtonTheme: FilledButtonThemeData(style: filledButtonStyle),
    elevatedButtonTheme: ElevatedButtonThemeData(style: elevatedButtonStyle),
    outlinedButtonTheme: OutlinedButtonThemeData(style: outlinedButtonStyle),
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: scheme.primary,
      foregroundColor: scheme.onPrimary,
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
    ),
    snackBarTheme: SnackBarThemeData(
      backgroundColor: scheme.inverseSurface,
      contentTextStyle: refinedTextTheme.bodyMedium?.copyWith(color: scheme.onInverseSurface),
      behavior: SnackBarBehavior.floating,
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: scheme.surfaceContainerHighest,
      contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(18),
        borderSide: BorderSide(color: scheme.outlineVariant),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(18),
        borderSide: BorderSide(color: scheme.outlineVariant),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(18),
        borderSide: BorderSide(color: scheme.primary, width: 1.4),
      ),
      prefixIconColor: scheme.onSurfaceVariant,
      suffixIconColor: scheme.onSurfaceVariant,
      hintStyle: refinedTextTheme.bodyMedium?.copyWith(color: scheme.onSurfaceVariant),
    ),
    chipTheme: ChipThemeData(
      backgroundColor: scheme.surfaceContainerHighest,
      selectedColor: scheme.primaryContainer,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      side: BorderSide(color: scheme.outlineVariant),
      labelStyle: refinedTextTheme.labelMedium?.copyWith(color: scheme.onSurface),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
    ),
    dividerTheme: DividerThemeData(
      color: scheme.outlineVariant,
      thickness: 1,
      space: 32,
    ),
    dialogTheme: DialogThemeData(
      backgroundColor: scheme.surface,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      titleTextStyle: refinedTextTheme.titleLarge,
      contentTextStyle: refinedTextTheme.bodyLarge,
      elevation: 0,
    ),
    visualDensity: VisualDensity.adaptivePlatformDensity,
  );
}
