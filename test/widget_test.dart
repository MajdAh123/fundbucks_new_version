// Basic smoke test.
//
// The real app (lib/main.dart) initializes Firebase, GetStorage and several
// GetX controllers before calling runApp, and doesn't expose a standalone
// App widget, so it can't be pumped directly in a widget test without
// mocking those platform integrations. This test instead does a lightweight
// sanity check against real app code (colors.dart) using a plain MaterialApp.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:fundbucks/app/utils/colors.dart';

void main() {
  testWidgets('renders a Scaffold with the app main color', (WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          backgroundColor: mainColor,
          body: const Center(child: Text('Fundbucks')),
        ),
      ),
    );

    expect(find.text('Fundbucks'), findsOneWidget);

    final scaffold = tester.widget<Scaffold>(find.byType(Scaffold));
    expect(scaffold.backgroundColor, mainColor);
  });
}
