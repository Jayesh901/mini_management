import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mini_management/main.dart';

void main() {
  testWidgets('Task 7.1: Login validation test', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pump(const Duration(seconds: 3));
    await tester.pump(const Duration(milliseconds: 800));

    expect(find.text('Welcome Back'), findsOneWidget);

    final usernameField = find.byType(TextFormField).at(0);
    final passwordField = find.byType(TextFormField).at(1);

    await tester.enterText(usernameField, '');
    await tester.enterText(passwordField, '');
    await tester.tap(find.text('Login'));
    await tester.pump();

    expect(find.text('Please enter username'), findsOneWidget);
    expect(find.text('Please enter password'), findsOneWidget);
  });

  testWidgets('Task 7.3: Test API error handling display', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pump(const Duration(seconds: 3));
    await tester.pump(const Duration(milliseconds: 800));

    final usernameField = find.byType(TextFormField).at(0);
    final passwordField = find.byType(TextFormField).at(1);

    await tester.enterText(usernameField, 'wronguser');
    await tester.enterText(passwordField, 'wrongpass');
    await tester.tap(find.text('Login'));
    await tester.pump();
    await tester.pump(const Duration(seconds: 2));

    expect(find.byType(Form), findsOneWidget);
  });
}
