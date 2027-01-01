// Stays on flutter/material until flex_color_picker supports material_ui.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../theme/app_theme.dart';
import '../theme/theme_controller.dart';

/// Pill button that switches between light ("Light Forge") and dark
/// ("Dark Forge") mode. With [compact] it shows the icon only.
class ThemeToggleButton extends StatelessWidget {
  const ThemeToggleButton({super.key, this.compact = false});

  final bool compact;

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<ThemeController>();
    final dark = controller.isDark(context);
    final c = ForgeColors.of(context);
    final text = Theme.of(context).textTheme;
    return Tooltip(
      message: dark ? 'Switch to light mode' : 'Switch to dark mode',
      child: Material(
        color: c.panelMuted,
        shape: StadiumBorder(side: BorderSide(color: c.line)),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: () => controller.toggle(context),
          hoverColor: c.lineSubtle,
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: compact ? 10 : 16,
              vertical: 8,
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  dark ? Icons.light_mode_outlined : Icons.dark_mode_outlined,
                  size: 20,
                  color: c.ink,
                ),
                if (!compact) ...[
                  const SizedBox(width: 8),
                  Text(
                    dark ? 'Dark Forge' : 'Light Forge',
                    style: text.labelLarge?.copyWith(
                      color: c.ink,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
