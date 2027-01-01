// Stays on flutter/material until flex_color_picker supports material_ui.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../models/canvas_format.dart';
import '../models/editor_state.dart';
import '../theme/app_theme.dart';
import 'controls_panel.dart';
import 'forge_widgets.dart';
import 'preview_canvas.dart';
import 'theme_toggle.dart';

/// Editor page: preview on the left, controls on the right. Each page gets
/// its own [EditorState] limited to [formats], and wears its tool's
/// [accent] colour.
class EditorScreen extends StatelessWidget {
  const EditorScreen({
    super.key,
    required this.title,
    required this.formats,
    this.accent = Forge.azure,
    this.accentDark = Forge.azureBright,
    this.soft = _azureSoft,
    this.icon = Icons.auto_awesome,
  });

  final String title;
  final List<CanvasFormat> formats;
  final Color accent;
  final Color accentDark;
  final Color Function(ForgeColors) soft;
  final IconData icon;

  static Color _azureSoft(ForgeColors c) => c.azureSoft;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final dark = theme.brightness == Brightness.dark;
    return Theme(
      data: AppTheme.withAccent(
        theme,
        dark ? accentDark : accent,
        soft(ForgeColors.of(context)),
      ),
      child: ChangeNotifierProvider(
        create: (_) => EditorState(formats: formats),
        child: _EditorView(title: title, icon: icon, tileColor: accent),
      ),
    );
  }
}

class _EditorView extends StatelessWidget {
  const _EditorView({
    required this.title,
    required this.icon,
    required this.tileColor,
  });

  final String title;
  final IconData icon;
  final Color tileColor;

  @override
  Widget build(BuildContext context) {
    final state = context.read<EditorState>();

    // Arrow keys move the image, except while typing in a text field.
    KeyEventResult onKey(FocusNode node, KeyEvent event) {
      if (event is KeyUpEvent || !state.hasImage) {
        return KeyEventResult.ignored;
      }
      final typing =
          FocusManager.instance.primaryFocus?.context
              ?.findAncestorWidgetOfExactType<EditableText>() !=
          null;
      if (typing) return KeyEventResult.ignored;
      final step = HardwareKeyboard.instance.isShiftPressed ? 10.0 : 1.0;
      final delta = switch (event.logicalKey) {
        LogicalKeyboardKey.arrowLeft => Offset(-step, 0),
        LogicalKeyboardKey.arrowRight => Offset(step, 0),
        LogicalKeyboardKey.arrowUp => Offset(0, -step),
        LogicalKeyboardKey.arrowDown => Offset(0, step),
        _ => null,
      };
      if (delta == null) return KeyEventResult.ignored;
      state.nudge(delta);
      return KeyEventResult.handled;
    }

    return Focus(
      autofocus: true,
      onKeyEvent: onKey,
      child: Scaffold(
        appBar: AppBar(
          toolbarHeight: 68,
          titleSpacing: 0,
          title: Row(
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: tileColor,
                  borderRadius: BorderRadius.circular(Forge.tileRadius),
                ),
                child: Icon(icon, color: Colors.white, size: 20),
              ),
              const SizedBox(width: 12),
              Flexible(child: Text(title, overflow: TextOverflow.ellipsis)),
            ],
          ),
          actions: [
            Consumer<EditorState>(
              builder: (context, state, _) =>
                  SpecChip('${state.format.label} px'),
            ),
            const SizedBox(width: 12),
            const ThemeToggleButton(),
            const SizedBox(width: 24),
          ],
        ),
        body: Row(
          children: [
            const Expanded(child: PreviewCanvas()),
            Material(
              color: ForgeColors.of(context).panel,
              shape: Border(
                left: BorderSide(color: ForgeColors.of(context).lineSubtle),
              ),
              child: const SizedBox(width: 340, child: ControlsPanel()),
            ),
          ],
        ),
      ),
    );
  }
}
