// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

// test/widget_test.dart
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:todo_app/main.dart'; // sesuai name di pubspec.yaml

void main() {
  testWidgets('App builds and shows title', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const TodoApp());

    // Pastikan AppBar title muncul (sesuaikan dengan title di main.dart)
    expect(find.text('To-Do Activity'), findsOneWidget);

    // Pastikan tombol tambah (+) ada
    expect(find.byIcon(Icons.add), findsOneWidget);
  });
}
