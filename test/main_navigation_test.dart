import 'package:field_inspector/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('Gallery is between Camera and Settings and opens gallery',
      (tester) async {
    const channel = MethodChannel('com.example.field_inspector/gallery');
    final calls = <String>[];
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      channel,
      (call) async {
        calls.add(call.method);
        return null;
      },
    );
    addTearDown(() => tester.binding.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, null));

    await tester.pumpWidget(const MaterialApp(home: MainScreen()));
    final navigation = tester.widget<NavigationBar>(find.byType(NavigationBar));
    expect(
        navigation.destinations
            .map((item) => (item as NavigationDestination).label),
        ['Camera', 'Gallery', 'Settings']);

    await tester.tap(find.text('Gallery'));
    await tester.pump();
    expect(calls, ['openGallery']);
    expect(
        tester.widget<NavigationBar>(find.byType(NavigationBar)).selectedIndex,
        0);
  });
}
