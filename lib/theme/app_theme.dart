// Stays on flutter/material until flex_color_picker supports material_ui.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

/// "App Icon Forge" design tokens from the Stitch redesign.
abstract final class Forge {
  // Light surfaces and text.
  static const canvas = Color(0xFFF4F7FA);
  static const panel = Color(0xFFFFFFFF);
  static const panelMuted = Color(0xFFEBF0F5);
  static const ink = Color(0xFF0F172A);
  static const inkMuted = Color(0xFF475569);
  static const inkSubtle = Color(0xFF64748B);
  static const line = Color(0xFFCBD5E1);
  static const lineSubtle = Color(0xFFE2E8F0);

  // Accents, one per tool.
  static const azure = Color(0xFF2563EB);
  static const azureSoft = Color(0xFFEFF6FF);
  static const teal = Color(0xFF0D9488);
  static const tealSoft = Color(0xFFF0FDFA);
  static const amber = Color(0xFFD97706);
  static const amberSoft = Color(0xFFFFFBEB);

  // Dark ("Dark Forge") surfaces and text.
  static const night = Color(0xFF0F172A);
  static const onNight = Color(0xFFF8FAFC);
  static const nightPanel = Color(0xFF1E293B);
  static const nightPanelMuted = Color(0xFF273449);
  static const nightInkMuted = Color(0xFFCBD5E1);
  static const nightInkSubtle = Color(0xFF94A3B8);
  static const nightLine = Color(0xFF475569);
  static const nightLineSubtle = Color(0xFF334155);

  // Lighter accents that read well on the dark surfaces.
  static const azureBright = Color(0xFF60A5FA);
  static const tealBright = Color(0xFF2DD4BF);
  static const amberBright = Color(0xFFFBBF24);

  static const display = 'Space Grotesk';
  static const body = 'Plus Jakarta Sans';
  static const mono = 'JetBrains Mono';

  static const cardRadius = 16.0;
  static const tileRadius = 12.0;
}

/// Theme colours that Material's [ColorScheme] has no slot for.
@immutable
class ForgeColors extends ThemeExtension<ForgeColors> {
  const ForgeColors({
    required this.canvas,
    required this.panel,
    required this.panelMuted,
    required this.ink,
    required this.inkMuted,
    required this.inkSubtle,
    required this.line,
    required this.lineSubtle,
    required this.azureSoft,
    required this.tealSoft,
    required this.amberSoft,
  });

  final Color canvas;
  final Color panel;
  final Color panelMuted;
  final Color ink;
  final Color inkMuted;
  final Color inkSubtle;
  final Color line;
  final Color lineSubtle;
  final Color azureSoft;
  final Color tealSoft;
  final Color amberSoft;

  static const light = ForgeColors(
    canvas: Forge.canvas,
    panel: Forge.panel,
    panelMuted: Forge.panelMuted,
    ink: Forge.ink,
    inkMuted: Forge.inkMuted,
    inkSubtle: Forge.inkSubtle,
    line: Forge.line,
    lineSubtle: Forge.lineSubtle,
    azureSoft: Forge.azureSoft,
    tealSoft: Forge.tealSoft,
    amberSoft: Forge.amberSoft,
  );

  static const dark = ForgeColors(
    canvas: Forge.night,
    panel: Forge.nightPanel,
    panelMuted: Forge.nightPanelMuted,
    ink: Forge.onNight,
    inkMuted: Forge.nightInkMuted,
    inkSubtle: Forge.nightInkSubtle,
    line: Forge.nightLine,
    lineSubtle: Forge.nightLineSubtle,
    azureSoft: Color(0xFF172554),
    tealSoft: Color(0xFF042F2E),
    amberSoft: Color(0xFF3B2308),
  );

  static ForgeColors of(BuildContext context) =>
      Theme.of(context).extension<ForgeColors>() ?? light;

  @override
  ForgeColors copyWith() => this;

  @override
  ForgeColors lerp(ForgeColors? other, double t) {
    if (other == null) return this;
    Color l(Color a, Color b) => Color.lerp(a, b, t)!;
    return ForgeColors(
      canvas: l(canvas, other.canvas),
      panel: l(panel, other.panel),
      panelMuted: l(panelMuted, other.panelMuted),
      ink: l(ink, other.ink),
      inkMuted: l(inkMuted, other.inkMuted),
      inkSubtle: l(inkSubtle, other.inkSubtle),
      line: l(line, other.line),
      lineSubtle: l(lineSubtle, other.lineSubtle),
      azureSoft: l(azureSoft, other.azureSoft),
      tealSoft: l(tealSoft, other.tealSoft),
      amberSoft: l(amberSoft, other.amberSoft),
    );
  }
}

/// Light and dark themes built from [Forge].
abstract final class AppTheme {
  static ThemeData get light => _build(
    ColorScheme.fromSeed(
      seedColor: Forge.azure,
      brightness: Brightness.light,
    ).copyWith(
      primary: Forge.azure,
      onPrimary: Colors.white,
      primaryContainer: Forge.azureSoft,
      onPrimaryContainer: Forge.azure,
      secondary: Forge.teal,
      onSecondary: Colors.white,
      secondaryContainer: Forge.tealSoft,
      onSecondaryContainer: Forge.ink,
      tertiary: Forge.amber,
      onTertiary: Colors.white,
      surface: Forge.panel,
      onSurface: Forge.ink,
      onSurfaceVariant: Forge.inkMuted,
      surfaceContainerLowest: Forge.panel,
      surfaceContainerLow: Forge.canvas,
      surfaceContainer: Forge.canvas,
      surfaceContainerHigh: Forge.panelMuted,
      surfaceContainerHighest: Forge.panelMuted,
      outline: Forge.line,
      outlineVariant: Forge.lineSubtle,
    ),
    ForgeColors.light,
  );

  static ThemeData get dark => _build(
    ColorScheme.fromSeed(
      seedColor: Forge.azure,
      brightness: Brightness.dark,
    ).copyWith(
      primary: Forge.azureBright,
      onPrimary: Forge.night,
      primaryContainer: const Color(0xFF172554),
      onPrimaryContainer: Forge.azureBright,
      secondary: Forge.tealBright,
      onSecondary: Forge.night,
      secondaryContainer: const Color(0xFF042F2E),
      onSecondaryContainer: Forge.onNight,
      tertiary: Forge.amberBright,
      onTertiary: Forge.night,
      surface: Forge.nightPanel,
      onSurface: Forge.onNight,
      onSurfaceVariant: Forge.nightInkMuted,
      surfaceContainerLowest: Forge.night,
      surfaceContainerLow: Forge.night,
      surfaceContainer: Forge.nightPanel,
      surfaceContainerHigh: Forge.nightPanelMuted,
      surfaceContainerHighest: Forge.nightPanelMuted,
      outline: Forge.nightLine,
      outlineVariant: Forge.nightLineSubtle,
    ),
    ForgeColors.dark,
  );

  static TextTheme _textTheme(TextTheme base, ForgeColors c) {
    TextStyle? display(TextStyle? s, double size, FontWeight w) => s?.copyWith(
      fontFamily: Forge.display,
      fontSize: size,
      fontWeight: w,
      letterSpacing: size >= 30 ? -0.03 * size : -0.01 * size,
      color: c.ink,
    );
    final body = base.apply(
      fontFamily: Forge.body,
      bodyColor: c.ink,
      displayColor: c.ink,
    );
    return body.copyWith(
      displaySmall: display(body.displaySmall, 44, FontWeight.w700),
      headlineMedium: display(body.headlineMedium, 30, FontWeight.w700),
      headlineSmall: display(body.headlineSmall, 24, FontWeight.w700),
      titleLarge: display(body.titleLarge, 20, FontWeight.w600),
      titleMedium: display(body.titleMedium, 16, FontWeight.w600),
      titleSmall: body.titleSmall?.copyWith(
        fontFamily: Forge.display,
        fontSize: 14,
        fontWeight: FontWeight.w600,
      ),
      bodyLarge: body.bodyLarge?.copyWith(fontSize: 15, height: 22 / 15),
      bodyMedium: body.bodyMedium?.copyWith(fontSize: 13.5),
      labelLarge: body.labelLarge?.copyWith(
        fontSize: 13,
        fontWeight: FontWeight.w600,
      ),
      labelSmall: body.labelSmall?.copyWith(
        fontFamily: Forge.mono,
        fontSize: 12,
        fontWeight: FontWeight.w500,
        letterSpacing: 0,
        color: c.inkSubtle,
      ),
    );
  }

  static ThemeData _build(ColorScheme scheme, ForgeColors c) {
    final base = ThemeData(colorScheme: scheme);
    final text = _textTheme(base.textTheme, c);
    final pill = const StadiumBorder();
    final tile = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(Forge.tileRadius),
    );
    return base.copyWith(
      extensions: [c],
      textTheme: text,
      scaffoldBackgroundColor: c.canvas,
      canvasColor: c.panel,
      dividerColor: c.lineSubtle,
      dividerTheme: DividerThemeData(color: c.lineSubtle, space: 1),
      appBarTheme: AppBarTheme(
        backgroundColor: c.panel,
        foregroundColor: c.ink,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleTextStyle: text.titleLarge,
        shape: Border(bottom: BorderSide(color: c.lineSubtle)),
      ),
      cardTheme: CardThemeData(
        color: c.panel,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(Forge.cardRadius),
          side: BorderSide(color: c.lineSubtle),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          shape: tile,
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          textStyle: text.labelLarge,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          shape: tile,
          foregroundColor: c.ink,
          side: BorderSide(color: c.line),
          textStyle: text.labelLarge,
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(shape: tile, textStyle: text.labelLarge),
      ),
      segmentedButtonTheme: SegmentedButtonThemeData(
        style: SegmentedButton.styleFrom(
          side: BorderSide(color: c.line),
          selectedBackgroundColor: scheme.primaryContainer,
          selectedForegroundColor: scheme.onPrimaryContainer,
          textStyle: text.labelLarge,
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: c.panelMuted,
        isDense: true,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(Forge.tileRadius),
          borderSide: BorderSide(color: c.lineSubtle),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(Forge.tileRadius),
          borderSide: BorderSide(color: c.lineSubtle),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(Forge.tileRadius),
          borderSide: BorderSide(color: scheme.primary, width: 2),
        ),
      ),
      switchTheme: SwitchThemeData(
        trackOutlineColor: WidgetStateProperty.resolveWith(
          (s) => s.contains(WidgetState.selected) ? null : c.line,
        ),
      ),
      listTileTheme: ListTileThemeData(
        shape: tile,
        titleTextStyle: text.bodyMedium,
      ),
      sliderTheme: SliderThemeData(
        activeTrackColor: scheme.primary,
        thumbColor: scheme.primary,
        inactiveTrackColor: c.lineSubtle,
      ),
      tooltipTheme: TooltipThemeData(
        decoration: BoxDecoration(
          color: Forge.night,
          borderRadius: BorderRadius.circular(8),
        ),
        textStyle: text.bodySmall?.copyWith(color: Forge.onNight),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: Forge.night,
        contentTextStyle: text.bodyMedium?.copyWith(color: Forge.onNight),
        shape: pill,
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: c.panel,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(Forge.cardRadius),
        ),
      ),
    );
  }

  /// [theme] with [accent] as its primary colour, so each tool page wears
  /// its own accent (azure, teal or amber).
  static ThemeData withAccent(ThemeData theme, Color accent, Color soft) {
    final dark = theme.brightness == Brightness.dark;
    final scheme = theme.colorScheme.copyWith(
      primary: accent,
      onPrimary: dark ? Forge.night : Colors.white,
      primaryContainer: soft,
      onPrimaryContainer: accent,
    );
    return theme.copyWith(
      colorScheme: scheme,
      sliderTheme: theme.sliderTheme.copyWith(
        activeTrackColor: accent,
        thumbColor: accent,
      ),
      segmentedButtonTheme: SegmentedButtonThemeData(
        style: theme.segmentedButtonTheme.style?.copyWith(
          backgroundColor: WidgetStateProperty.resolveWith(
            (s) => s.contains(WidgetState.selected) ? soft : null,
          ),
          foregroundColor: WidgetStateProperty.resolveWith(
            (s) => s.contains(WidgetState.selected) ? accent : null,
          ),
        ),
      ),
      inputDecorationTheme: theme.inputDecorationTheme.copyWith(
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(Forge.tileRadius),
          borderSide: BorderSide(color: accent, width: 2),
        ),
      ),
    );
  }
}
