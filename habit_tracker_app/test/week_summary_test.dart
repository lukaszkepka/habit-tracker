import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:habit_tracker_app/core/domain/habit_appearance.dart';
import 'package:habit_tracker_app/ui/components/habit_bars.dart';
import 'package:habit_tracker_app/ui/components/habit_icon_tile.dart';
import 'package:habit_tracker_app/ui/components/stat_card.dart';
import 'package:habit_tracker_app/ui/theme/modern_theme.dart';

void main() {
  for (final count in [1, 5, 12, 30]) {
    for (final textScale in [1.0, 2.0]) {
      testWidgets('$count bars stay in one row on the right two thirds, '
          'text scale $textScale', (tester) async {
        tester.view.physicalSize = const Size(320, 1000);
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.reset);

        await tester.pumpWidget(
          MaterialApp(
            theme: ModernTheme.dark(),
            home: MediaQuery(
              data: MediaQueryData(textScaler: TextScaler.linear(textScale)),
              child: Scaffold(
                body: StatCard(
                  hero: true,
                  value: const Text('100%'),
                  caption: 'of your weekly goals',
                  secondaryCaption: 'No habits completed yet',
                  side: HabitBars(
                    bars: [
                      for (var i = 0; i < count; i++)
                        HabitBarValue(
                          value: 0.5,
                          icon: HabitIcon.values.first,
                          tint: HabitTint.values.first,
                        ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );

        expect(tester.takeException(), isNull);
        final row = tester.getRect(
          find.ancestor(of: find.byType(HabitBars), matching: find.byType(Row)),
        );
        final bars = tester.getRect(find.byType(HabitBars));
        expect(bars.width, moreOrLessEquals(row.width * 2 / 3));
        expect(bars.right, moreOrLessEquals(row.right));

        final tiles = find.byType(HabitIconTile);
        expect(tiles, findsNWidgets(count));
        final tops = {
          for (var i = 0; i < count; i++) tester.getRect(tiles.at(i)).top,
        };
        expect(tops, hasLength(1));
      });
    }
  }
}
