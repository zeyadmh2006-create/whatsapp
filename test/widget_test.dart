import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:whatsapp/ChatScreen.dart';

void main() {
  testWidgets('ChatScreen smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(
      MaterialApp(
        home: ChatScreen(),
      ),
    );

    expect(find.text('zeyad hashish'), findsOneWidget);
    expect(find.text('Hello'), findsOneWidget);
  });
}
