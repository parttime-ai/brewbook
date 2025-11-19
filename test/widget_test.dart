// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:brewbook/main.dart';

void main() {
  testWidgets('BrewBook app smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const BrewBookApp());
    await tester.pumpAndSettle();

    // Verify that the app builds successfully
    // The router redirects '/' to '/start', so we should see the start page
    expect(find.byType(MaterialApp), findsOneWidget);
  });
}
