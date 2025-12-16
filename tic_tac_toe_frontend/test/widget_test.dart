import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tic_tac_toe_frontend/main.dart';

void main() {
  testWidgets('Home shows mode selection buttons', (WidgetTester tester) async {
    await tester.pumpWidget(const TicTacToeApp());
    await tester.pumpAndSettle();

    expect(find.text('Tic Tac Toe'), findsWidgets);
    expect(find.byIcon(Icons.group), findsOneWidget);
    expect(find.text('Player vs Player'), findsOneWidget);
    expect(find.byIcon(Icons.smart_toy_outlined), findsOneWidget);
    expect(find.text('Player vs Computer'), findsOneWidget);
  });

  testWidgets('Navigate to PvP game screen', (WidgetTester tester) async {
    await tester.pumpWidget(const TicTacToeApp());
    await tester.pumpAndSettle();
    await tester.tap(find.text('Player vs Player'));
    await tester.pumpAndSettle();

    expect(find.text('Player vs Player'), findsWidgets);
    expect(find.textContaining('turn'), findsOneWidget);
  });
}
