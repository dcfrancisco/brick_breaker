import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:brick_breaker/widgets/score_card.dart';

void main() {
  testWidgets('ScoreCard shows initial score and updates', (
    WidgetTester tester,
  ) async {
    final score = ValueNotifier<int>(0);

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(body: ScoreCard(score: score)),
      ),
    );

    // Initial text should show score 0.
    expect(find.text('SCORE: 0'), findsOneWidget);

    // Update the score and verify the widget updates.
    score.value = 7;
    await tester.pump();
    expect(find.text('SCORE: 7'), findsOneWidget);
  });
}
