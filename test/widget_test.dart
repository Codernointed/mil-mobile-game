// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:truthforge/main.dart';

void main() {
  testWidgets('TruthForge app smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const TruthForgeApp());

    // Verify that the app loads the splash screen
    expect(find.text('TruthForge'), findsOneWidget);

    // Verify that we have the main menu elements
    expect(find.text('3D Open World Adventure'), findsOneWidget);
    expect(find.text('Explore • Learn • Choose Your Path'), findsOneWidget);

    // Verify menu buttons are present
    expect(find.text('Story Mode'), findsOneWidget);
    expect(find.text('3D Open World'), findsOneWidget);
    expect(find.text('Artifact Gallery'), findsOneWidget);
    expect(find.text('Settings'), findsOneWidget);
  });

  testWidgets('Menu navigation test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const TruthForgeApp());
    await tester.pumpAndSettle();

    // Verify we can tap the 3D Open World button
    await tester.tap(find.text('3D Open World'));
    await tester.pumpAndSettle();

    // Verify we're on the 3D world screen
    expect(find.text('TruthForge World'), findsOneWidget);
    expect(find.text('Ghana - Information Ecosystem'), findsOneWidget);
  });
}
