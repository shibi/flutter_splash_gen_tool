// Stays on flutter/material until flex_color_picker supports material_ui.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:splash_genx/main.dart';
import 'package:splash_genx/theme/app_theme.dart';
import 'package:splash_genx/theme/theme_controller.dart';

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  test('themes use the Forge palette', () {
    expect(AppTheme.light.colorScheme.primary, Forge.azure);
    expect(AppTheme.light.colorScheme.secondary, Forge.teal);
    expect(AppTheme.light.colorScheme.tertiary, Forge.amber);
    expect(AppTheme.light.scaffoldBackgroundColor, Forge.canvas);
    expect(AppTheme.light.textTheme.displaySmall?.fontFamily, Forge.display);
    expect(AppTheme.light.textTheme.bodyLarge?.fontFamily, Forge.body);
    expect(AppTheme.dark.colorScheme.brightness, Brightness.dark);
    expect(AppTheme.dark.scaffoldBackgroundColor, Forge.night);
    expect(AppTheme.dark.extension<ForgeColors>(), ForgeColors.dark);
  });

  testWidgets('toggle switches between light and dark and is remembered', (
    tester,
  ) async {
    tester.platformDispatcher.platformBrightnessTestValue = Brightness.light;
    addTearDown(tester.platformDispatcher.clearPlatformBrightnessTestValue);

    await tester.pumpWidget(SplashGenXApp(themeController: ThemeController()));
    expect(
      Theme.of(tester.element(find.text('Splash GenX').first)).brightness,
      Brightness.light,
    );

    expect(find.text('Light Forge'), findsOneWidget);

    await tester.tap(find.byTooltip('Switch to dark mode'));
    await tester.pumpAndSettle();
    expect(
      Theme.of(tester.element(find.text('Splash GenX').first)).brightness,
      Brightness.dark,
    );
    expect(find.byTooltip('Switch to light mode'), findsOneWidget);
    expect(find.text('Dark Forge'), findsOneWidget);

    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getString('themeMode'), 'dark');
    expect((await ThemeController.load()).mode, ThemeMode.dark);
  });
}
