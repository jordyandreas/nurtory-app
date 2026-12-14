import 'package:flutter/widgets.dart';
import 'package:flutter_svg/flutter_svg.dart';

/// The same line icons as the web app: Lucide, plus our own diaper and pump.
enum AppIcons { home, feed, diaper, pump, sleep }

/// Takes its size and color from the surrounding [IconTheme], like [Icon].
class AppIcon extends StatelessWidget {
  const new(this.icon, {super.key});

  final AppIcons icon;

  @override
  Widget build(BuildContext context) {
    final theme = IconTheme.of(context);

    return SvgPicture.asset(
      'assets/icons/${icon.name}.svg',
      width: theme.size,
      height: theme.size,
      colorFilter: ColorFilter.mode(theme.color!, BlendMode.srcIn),
      // Every icon in the app sits next to its text label.
      excludeFromSemantics: true,
    );
  }
}
