import 'package:field_inspector/screens/settings_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('settings save text changes without a save button',
      (tester) async {
    SharedPreferences.setMockInitialValues({});
    await tester.pumpWidget(const MaterialApp(home: SettingsScreen()));
    await tester.pumpAndSettle();

    expect(find.text('Save Settings'), findsNothing);
    await tester.enterText(find.byType(TextField).first, 'Site A');
    await tester.pumpAndSettle();

    final preferences = await SharedPreferences.getInstance();
    expect(preferences.getString('project_name'), 'Site A');
  });

  testWidgets('photo sequence reset makes the next photo number one',
      (tester) async {
    SharedPreferences.setMockInitialValues({'photo_sequence': 27});
    await tester.pumpWidget(const MaterialApp(home: SettingsScreen()));
    await tester.pumpAndSettle();

    final resetButton = find.widgetWithText(TextButton, 'Reset');
    await tester.ensureVisible(resetButton);
    await tester.pumpAndSettle();
    await tester.tap(resetButton);
    await tester.pumpAndSettle();

    final preferences = await SharedPreferences.getInstance();
    expect(preferences.getInt('photo_sequence'), 1);
    expect(find.text('Next photo number reset to 1'), findsOneWidget);
  });
}
