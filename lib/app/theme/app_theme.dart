import 'package:material_ui/material_ui.dart';
import 'package:nurtory/app/theme/app_colors.dart';
import 'package:nurtory/app/theme/app_dimens.dart';

const _fontFamily = 'Nunito';

/// Every role is set by hand. A scheme generated from one seed color would
/// drift away from the web app's palette.
const _colorScheme = ColorScheme(
  brightness: Brightness.light,
  primary: AppPalette.primary,
  onPrimary: Colors.white,
  primaryContainer: Color(0xFFE4D9FC),
  onPrimaryContainer: Color(0xFF4C3D6E),
  secondary: Color(0xFF4C3D6E),
  onSecondary: Colors.white,
  secondaryContainer: Color(0xFFE4D9FC),
  onSecondaryContainer: Color(0xFF4C3D6E),
  error: AppPalette.error,
  onError: Colors.white,
  surface: AppPalette.background,
  onSurface: AppPalette.foreground,
  onSurfaceVariant: AppPalette.mutedForeground,
  surfaceContainerLowest: AppPalette.card,
  surfaceContainerLow: AppPalette.card,
  surfaceContainer: AppPalette.card,
  surfaceContainerHigh: AppPalette.muted,
  surfaceContainerHighest: AppPalette.muted,
  outline: AppPalette.outline,
  outlineVariant: AppPalette.border,
  inverseSurface: AppPalette.foreground,
  onInverseSurface: Colors.white,
  inversePrimary: Color(0xFFE4D9FC),
  surfaceTint: Colors.transparent,
);

ThemeData buildAppTheme() {
  final base = ThemeData(
    colorScheme: _colorScheme,
    fontFamily: _fontFamily,
    extensions: const [AppColors.light],
  );
  final text = _textTheme(base.textTheme);

  const buttonSize = Size(minTouchTarget, minTouchTarget);
  const buttonPadding = EdgeInsets.symmetric(
    horizontal: Gap.xl,
    vertical: Gap.md,
  );

  return base.copyWith(
    textTheme: text,
    appBarTheme: AppBarThemeData(
      backgroundColor: _colorScheme.surface,
      foregroundColor: _colorScheme.onSurface,
      elevation: 0,
      scrolledUnderElevation: 0,
      centerTitle: false,
      titleTextStyle: text.titleLarge,
    ),
    cardTheme: const CardThemeData(
      color: AppPalette.card,
      elevation: 0,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        side: BorderSide(color: AppPalette.border),
        borderRadius: BorderRadius.all(Radius.circular(Corner.card)),
      ),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        minimumSize: buttonSize,
        padding: buttonPadding,
        shape: const StadiumBorder(),
        textStyle: text.labelLarge,
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        minimumSize: buttonSize,
        padding: buttonPadding,
        shape: const StadiumBorder(),
        side: const BorderSide(color: AppPalette.outline),
        textStyle: text.labelLarge,
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        minimumSize: buttonSize,
        shape: const StadiumBorder(),
        textStyle: text.labelLarge,
      ),
    ),
    inputDecorationTheme: InputDecorationThemeData(
      filled: true,
      fillColor: AppPalette.card,
      contentPadding: const EdgeInsets.symmetric(
        horizontal: 20,
        vertical: Gap.lg,
      ),
      labelStyle: const TextStyle(color: AppPalette.mutedForeground),
      hintStyle: const TextStyle(color: AppPalette.mutedForeground),
      border: _inputBorder(AppPalette.outline),
      enabledBorder: _inputBorder(AppPalette.outline),
      focusedBorder: _inputBorder(AppPalette.primary, width: 2),
      errorBorder: _inputBorder(AppPalette.error),
      focusedErrorBorder: _inputBorder(AppPalette.error, width: 2),
    ),
    chipTheme: ChipThemeData(
      color: WidgetStateProperty.resolveWith(
        (states) => states.contains(WidgetState.selected)
            ? AppPalette.primary
            : AppPalette.muted,
      ),
      side: BorderSide.none,
      shape: const StadiumBorder(),
      showCheckmark: false,
      labelStyle: text.labelLarge!.copyWith(
        color: WidgetStateColor.resolveWith(
          (states) => states.contains(WidgetState.selected)
              ? _colorScheme.onPrimary
              : AppPalette.mutedForeground,
        ),
      ),
      padding: const EdgeInsets.symmetric(horizontal: Gap.sm, vertical: Gap.md),
    ),
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: _colorScheme.primary,
      foregroundColor: _colorScheme.onPrimary,
      shape: const CircleBorder(),
    ),
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: AppPalette.card,
      indicatorColor: _colorScheme.primaryContainer,
      labelTextStyle: WidgetStateProperty.resolveWith(
        (states) => text.labelMedium!.copyWith(
          color: states.contains(WidgetState.selected)
              ? AppPalette.primary
              : AppPalette.mutedForeground,
        ),
      ),
    ),
    bottomSheetTheme: const BottomSheetThemeData(
      backgroundColor: AppPalette.card,
      showDragHandle: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(Corner.sheet)),
      ),
    ),
    dialogTheme: const DialogThemeData(
      backgroundColor: AppPalette.card,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(Corner.sheet)),
      ),
    ),
    snackBarTheme: SnackBarThemeData(
      behavior: SnackBarBehavior.floating,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(Corner.message)),
      ),
      contentTextStyle: text.bodyMedium!.copyWith(color: Colors.white),
    ),
  );
}

TextTheme _textTheme(TextTheme base) {
  // ThemeData leaves font sizes empty until a widget reads the theme. The
  // component themes above copy these styles earlier, so fill the sizes now.
  final sized = Typography.material2021().englishLike.merge(base);

  // Nunito looks thin at w400 on phones, so running text uses w500. Material's
  // letter spacing is tuned for Roboto and is too loose here.
  TextStyle style(TextStyle? style, FontWeight weight) =>
      style!.copyWith(fontWeight: weight, letterSpacing: 0);

  return TextTheme(
    displayLarge: style(sized.displayLarge, FontWeight.w700),
    displayMedium: style(sized.displayMedium, FontWeight.w700),
    displaySmall: style(sized.displaySmall, FontWeight.w700),
    headlineLarge: style(sized.headlineLarge, FontWeight.w700),
    headlineMedium: style(sized.headlineMedium, FontWeight.w700),
    headlineSmall: style(sized.headlineSmall, FontWeight.w700),
    titleLarge: style(sized.titleLarge, FontWeight.w700),
    titleMedium: style(sized.titleMedium, FontWeight.w600),
    titleSmall: style(sized.titleSmall, FontWeight.w600),
    bodyLarge: style(sized.bodyLarge, FontWeight.w500),
    bodyMedium: style(sized.bodyMedium, FontWeight.w500),
    bodySmall: style(sized.bodySmall, FontWeight.w500),
    labelLarge: style(sized.labelLarge, FontWeight.w700),
    labelMedium: style(sized.labelMedium, FontWeight.w600),
    labelSmall: style(sized.labelSmall, FontWeight.w600),
  ).apply(
    bodyColor: AppPalette.foreground,
    displayColor: AppPalette.foreground,
  );
}

OutlineInputBorder _inputBorder(Color color, {double width = 1}) =>
    OutlineInputBorder(
      borderRadius: const BorderRadius.all(Radius.circular(Corner.control)),
      borderSide: BorderSide(color: color, width: width),
    );

extension TabularFigures on TextStyle {
  /// Equal-width digits, so running durations and clocks do not jitter.
  TextStyle get tabular =>
      copyWith(fontFeatures: const [FontFeature.tabularFigures()]);
}
