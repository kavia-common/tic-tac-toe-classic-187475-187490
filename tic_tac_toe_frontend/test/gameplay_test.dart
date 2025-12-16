import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tic_tac_toe_frontend/main.dart';

void main() {
  testWidgets('Tap grid places X in PvP', (WidgetTester tester) async {
    await tester.pumpWidget(const TicTacToeApp());
    await tester.pumpAndSettle();
    await tester.tap(find.text('Player vs Player'));
    await tester.pumpAndSettle();

    // Tap first cell
    final gridTiles = find.byType(InkWell);
    expect(gridTiles, findsNWidgets(9));
    await tester.tap(gridTiles.at(0));
    await tester.pumpAndSettle();

    // After first move, X should appear
    expect(find.text('X'), findsWidgets);
    expect(find.textContaining('Player O turn'), findsOneWidget);
  });
}
