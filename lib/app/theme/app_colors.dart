import 'package:material_ui/material_ui.dart';

/// Raw palette. Widgets read colors from the theme, not from here.
abstract final class AppPalette {
  static const background = Color(0xFFF7F4FF);
  static const card = Color(0xFFFFFFFF);
  static const foreground = Color(0xFF443D5C);
  static const muted = Color(0xFFF0EBFA);
  static const border = Color(0xFFE2DAF2);

  /// The web app's brand purple. White text on it is only 4.14:1, so it is for
  /// icons and large shapes. Text and buttons use [primary].
  static const brand = Color(0xFF7C6CE0);

  // Darker than the web values so small text reaches 4.5:1.
  static const primary = Color(0xFF6656CC);
  static const mutedForeground = Color(0xFF6B6185);
  static const error = Color(0xFFB83A45);

  /// Input borders need 3:1 to be visible as a control. [border] is decorative.
  static const outline = Color(0xFF847AA3);
}

/// A soft fill and the text or icon color that is readable on it.
@immutable
class Tone {
  const new(this.background, this.foreground);

  final Color background;
  final Color foreground;

  Tone lerpTo(Tone other, double t) => Tone(
    Color.lerp(background, other.background, t)!,
    Color.lerp(foreground, other.foreground, t)!,
  );
}

/// Colors that Material's [ColorScheme] has no role for.
@immutable
class AppColors extends ThemeExtension<AppColors> {
  const new({
    required this.brand,
    required this.lilac,
    required this.sky,
    required this.mint,
    required this.feed,
    required this.pump,
    required this.diaper,
    required this.sleep,
  });

  static const light = AppColors(
    brand: AppPalette.brand,
    lilac: Tone(Color(0xFFE4D9FC), Color(0xFF4C3D6E)),
    sky: Tone(Color(0xFFD4E2F8), Color(0xFF3D5270)),
    mint: Tone(Color(0xFFD8EBE3), Color(0xFF3D6B58)),
    feed: Tone(Color(0xFFE4D9FC), Color(0xFF4C3D6E)),
    pump: Tone(Color(0xFFEDE9FE), Color(0xFF5B21B6)),
    diaper: Tone(Color(0xFFFEF3C7), Color(0xFF92400E)),
    sleep: Tone(Color(0xFFE0E7FF), Color(0xFF3730A3)),
  );

  final Color brand;
  final Tone lilac;
  final Tone sky;
  final Tone mint;

  // One tone per log type, used on icons and tags.
  final Tone feed;
  final Tone pump;
  final Tone diaper;
  final Tone sleep;

  @override
  AppColors copyWith({
    Color? brand,
    Tone? lilac,
    Tone? sky,
    Tone? mint,
    Tone? feed,
    Tone? pump,
    Tone? diaper,
    Tone? sleep,
  }) => AppColors(
    brand: brand ?? this.brand,
    lilac: lilac ?? this.lilac,
    sky: sky ?? this.sky,
    mint: mint ?? this.mint,
    feed: feed ?? this.feed,
    pump: pump ?? this.pump,
    diaper: diaper ?? this.diaper,
    sleep: sleep ?? this.sleep,
  );

  @override
  AppColors lerp(AppColors? other, double t) {
    if (other == null) return this;
    return AppColors(
      brand: Color.lerp(brand, other.brand, t)!,
      lilac: lilac.lerpTo(other.lilac, t),
      sky: sky.lerpTo(other.sky, t),
      mint: mint.lerpTo(other.mint, t),
      feed: feed.lerpTo(other.feed, t),
      pump: pump.lerpTo(other.pump, t),
      diaper: diaper.lerpTo(other.diaper, t),
      sleep: sleep.lerpTo(other.sleep, t),
    );
  }
}

extension AppColorsContext on BuildContext {
  AppColors get appColors => Theme.of(this).extension<AppColors>()!;
}
