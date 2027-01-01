// Stays on flutter/material until flex_color_picker supports material_ui.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../models/canvas_format.dart';
import '../theme/app_theme.dart';
import 'editor_screen.dart';
import 'forge_widgets.dart';
import 'theme_toggle.dart';

/// One generator on the start page. Each tool has its own accent colour,
/// which its editor page wears as well.
class ForgeTool {
  const ForgeTool({
    required this.title,
    required this.spec,
    required this.icon,
    required this.accent,
    required this.accentDark,
    required this.soft,
    required this.formats,
  });

  final String title;
  final String spec;
  final IconData icon;
  final Color accent;
  final Color accentDark;
  final Color Function(ForgeColors) soft;
  final List<CanvasFormat> formats;

  static final all = [
    ForgeTool(
      title: 'Create Splash Icon',
      spec: '1152 / 960 px PNG · Safe-zone centred',
      icon: Icons.auto_awesome,
      accent: Forge.azure,
      accentDark: Forge.azureBright,
      soft: (c) => c.azureSoft,
      formats: CanvasFormat.splashFormats,
    ),
    ForgeTool(
      title: 'Create Branding Logo',
      spec: '800 × 320 PNG · Safe-margin guides',
      icon: Icons.branding_watermark,
      accent: Forge.teal,
      accentDark: Forge.tealBright,
      soft: (c) => c.tealSoft,
      formats: const [CanvasFormat.branding],
    ),
    ForgeTool(
      title: 'Flutter Launcher Icon',
      spec: '1024 × 1024 PNG · Adaptive safe zone',
      icon: Icons.apps_rounded,
      accent: Forge.amber,
      accentDark: Forge.amberBright,
      soft: (c) => c.amberSoft,
      formats: const [CanvasFormat.launcherIcon],
    ),
  ];

  Color accentFor(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark ? accentDark : accent;

  void open(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => EditorScreen(
          title: title,
          formats: formats,
          accent: accent,
          accentDark: accentDark,
          soft: soft,
          icon: icon,
        ),
      ),
    );
  }
}

/// Landing page: "App Icon Forge" split workbench. Generators on the left,
/// showcase graphics on the right.
class StartScreen extends StatelessWidget {
  const StartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            const _TopBar(),
            Expanded(
              child: LayoutBuilder(
                builder: (context, box) {
                  final wide = box.maxWidth >= 1000;
                  final padding = EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: wide ? 32 : 24,
                  );
                  if (!wide) {
                    return SingleChildScrollView(
                      padding: padding,
                      child: const Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          _Generators(),
                          SizedBox(height: 32),
                          _Showcase(),
                        ],
                      ),
                    );
                  }
                  return SingleChildScrollView(
                    padding: padding,
                    child: ConstrainedBox(
                      constraints: BoxConstraints(
                        minHeight: box.maxHeight - padding.vertical,
                      ),
                      child: Center(
                        child: ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 1232),
                          child: const Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Expanded(flex: 5, child: _Generators()),
                              SizedBox(width: 32),
                              Expanded(flex: 7, child: _Showcase()),
                            ],
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            const _StatusBar(),
          ],
        ),
      ),
    );
  }
}

class _TopBar extends StatelessWidget {
  const _TopBar();

  @override
  Widget build(BuildContext context) {
    final c = ForgeColors.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      decoration: BoxDecoration(
        color: c.panel,
        border: Border(bottom: BorderSide(color: c.lineSubtle)),
      ),
      child: LayoutBuilder(
        builder: (context, box) => Row(
          children: [
            const ForgeMark(),
            const SizedBox(width: 8),
            Text('Splash GenX', style: Theme.of(context).textTheme.titleLarge),
            const Spacer(),
            if (box.maxWidth >= 760) ...const [
              SpecChip('iOS AppIcon'),
              SizedBox(width: 8),
              SpecChip('Android Adaptive'),
              SizedBox(width: 8),
              SpecChip('Flutter Splash'),
              Spacer(),
            ],
            ThemeToggleButton(compact: box.maxWidth < 480),
          ],
        ),
      ),
    );
  }
}

class _Generators extends StatelessWidget {
  const _Generators();

  @override
  Widget build(BuildContext context) {
    final c = ForgeColors.of(context);
    final text = Theme.of(context).textTheme;
    final azure = Theme.of(context).colorScheme.primary;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SpecChip(
          'ICON & SPLASH GENERATOR',
          background: c.azureSoft,
          foreground: azure,
        ),
        const SizedBox(height: 8),
        Text('Splash GenX', style: text.displaySmall),
        const SizedBox(height: 8),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 520),
          child: Text(
            'Tools for Flutter splash screens and app icons. Pick a '
            'generator to craft platform-ready assets in one pass.',
            style: text.bodyLarge?.copyWith(color: c.inkMuted),
          ),
        ),
        const SizedBox(height: 24),
        for (final (i, tool) in ForgeTool.all.indexed) ...[
          if (i > 0) const SizedBox(height: 16),
          _ActionCard(tool: tool),
        ],
      ],
    );
  }
}

/// Generator button: accent tile, title, spec line and a chevron. Hover
/// tints the card with the tool's accent.
class _ActionCard extends StatefulWidget {
  const _ActionCard({required this.tool});

  final ForgeTool tool;

  @override
  State<_ActionCard> createState() => _ActionCardState();
}

class _ActionCardState extends State<_ActionCard> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    final c = ForgeColors.of(context);
    final text = Theme.of(context).textTheme;
    final tool = widget.tool;
    final accent = tool.accentFor(context);
    final dark = Theme.of(context).brightness == Brightness.dark;
    return MouseRegion(
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        decoration: BoxDecoration(
          color: _hover ? tool.soft(c) : c.panel,
          borderRadius: BorderRadius.circular(Forge.cardRadius),
          border: Border.all(color: _hover ? accent : c.lineSubtle),
          boxShadow: const [
            BoxShadow(
              color: Color(0x0D0F172A),
              blurRadius: 2,
              offset: Offset(0, 1),
            ),
          ],
        ),
        child: Material(
          type: MaterialType.transparency,
          child: InkWell(
            borderRadius: BorderRadius.circular(Forge.cardRadius),
            hoverColor: Colors.transparent,
            focusColor: tool.soft(c),
            onTap: () => tool.open(context),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: tool.accent,
                      borderRadius: BorderRadius.circular(Forge.tileRadius),
                    ),
                    child: Icon(tool.icon, color: Colors.white, size: 22),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(tool.title, style: text.titleMedium),
                        const SizedBox(height: 4),
                        Text(tool.spec, style: text.labelSmall),
                      ],
                    ),
                  ),
                  const SizedBox(width: 16),
                  Icon(
                    Icons.chevron_right,
                    color: _hover
                        ? accent
                        : (dark ? c.inkSubtle : Forge.inkSubtle),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _Showcase extends StatelessWidget {
  const _Showcase();

  @override
  Widget build(BuildContext context) {
    final c = ForgeColors.of(context);
    final text = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ForgePanel(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Image.asset(
                'assets/images/showcase_grid.jpg',
                height: 288,
                fit: BoxFit.cover,
                semanticLabel:
                    'Isometric showcase of rounded app icons on a squircle '
                    'measurement grid',
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 16,
                ),
                decoration: BoxDecoration(
                  border: Border(top: BorderSide(color: c.lineSubtle)),
                ),
                child: Wrap(
                  alignment: WrapAlignment.spaceBetween,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: 10,
                          height: 10,
                          decoration: BoxDecoration(
                            color: Theme.of(context).colorScheme.primary,
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          'Squircle & Safe-Zone Grid',
                          style: text.titleMedium,
                        ),
                      ],
                    ),
                    Text(
                      '1024px Master → Android · iOS',
                      style: text.labelSmall?.copyWith(color: c.inkMuted),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                flex: 7,
                child: ForgePanel(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Image.asset(
                        'assets/images/adaptive_layers.jpg',
                        height: 160,
                        fit: BoxFit.cover,
                        semanticLabel:
                            'Layered foreground emblem, mask and gradient '
                            'background of an adaptive icon',
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          border: Border(top: BorderSide(color: c.lineSubtle)),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: Text(
                                'Adaptive Foreground & Mask',
                                style: text.labelLarge?.copyWith(
                                  fontWeight: FontWeight.w500,
                                ),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            SpecChip(
                              'Android 8+',
                              background: c.tealSoft,
                              foreground: c.ink,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 4,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                flex: 5,
                child: ForgePanel(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('EXPORT TARGETS', style: text.labelSmall),
                          const SizedBox(height: 4),
                          Text(
                            'Ready for pubspec.yaml',
                            style: text.titleMedium,
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          for (final t in const [
                            'flutter_native_splash',
                            'branding',
                            'flutter_launcher_icons',
                          ])
                            SpecChip(
                              t,
                              foreground: c.ink,
                              radius: Forge.tileRadius,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 4,
                              ),
                            ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _StatusBar extends StatelessWidget {
  const _StatusBar();

  @override
  Widget build(BuildContext context) {
    final c = ForgeColors.of(context);
    final text = Theme.of(context).textTheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
      decoration: BoxDecoration(
        color: c.panel,
        border: Border(top: BorderSide(color: c.lineSubtle)),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              'Flutter 3.x Asset Pipeline · Windows Desktop',
              style: text.labelSmall,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          Text(
            '©shibin.pr',
            style: text.labelSmall?.copyWith(color: c.inkMuted),
          ),
        ],
      ),
    );
  }
}
