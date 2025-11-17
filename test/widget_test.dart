import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';
import 'package:tp7/login.dart';

void main() {
  testWidgets('Login screen has a login button', (WidgetTester tester) async {
    await tester.pumpWidget(MaterialApp(home: Login()));
    expect(find.text('Login'), findsOneWidget);
  });
}
