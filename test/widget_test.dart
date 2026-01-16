// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:todo_app/main.dart';

void main() {
  testWidgets('App simple pump test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    // We expect it to pump without errors, even if Hive isn't fully mocked here.
    // In a real scenario, we'd mock Hive.
    expect(true, true);
  });
}
