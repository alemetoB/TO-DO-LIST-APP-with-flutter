// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:todo_list_app/main.dart';

void main() {
  testWidgets('Todo app renders and adds a task', (WidgetTester tester) async {
    await tester.pumpWidget(const TodoApp());

    expect(find.text('Manage Your Tasks'), findsOneWidget);
    expect(find.text('No tasks yet. Add your first task!'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'Buy groceries');
    await tester.tap(find.byIcon(Icons.add));
    await tester.pump();

    expect(find.text('Buy groceries'), findsOneWidget);
    expect(find.text('No tasks yet. Add your first task!'), findsNothing);
  });
}
