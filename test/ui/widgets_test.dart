import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nod/ui/widgets.dart';

void main() {
  testWidgets('TimeLeft counts down on its own', (t) async {
    // Real time: the countdown reads DateTime.now(), so let a second pass.
    await t.runAsync(() async {
      await t.pumpWidget(MaterialApp(home: TimeLeft(DateTime.now().add(const Duration(seconds: 30)))));
      final first = (t.widget(find.textContaining('s left')) as Text).data;
      await Future<void>.delayed(const Duration(milliseconds: 2100));
      await t.pump();
      final later = (t.widget(find.textContaining('s left')) as Text).data;
      expect(later, isNot(first));
    });
  });

  test('left', () {
    expect(left(const Duration(seconds: -1)), 'expired');
    expect(left(const Duration(seconds: 42)), '42 s left');
    expect(left(const Duration(minutes: 5, seconds: 3)), '5 min left');
    expect(left(const Duration(hours: 2, minutes: 7)), '2 h 7 min left');
  });
}
