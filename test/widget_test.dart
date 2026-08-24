// Basic Flutter widget test for Ali Hassan Portfolio

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:ali_hassan_portfolio/app.dart';

void main() {
  testWidgets('Portfolio app smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const AliHassanPortfolio());

    // Verify that the name appears on screen
    expect(find.text('Ali Hassan'), findsWidgets);
  });
}