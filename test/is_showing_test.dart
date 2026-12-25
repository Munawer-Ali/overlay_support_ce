import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:overlay_support_ce/overlay_support.dart';

import 'overlay_support_test.dart' show FakeOverlay;

void main() {
  testWidgets('isShowing is true until dismiss is called', (tester) async {
    OverlaySupportEntry? entry;
    await tester.pumpWidget(FakeOverlay(child: Builder(builder: (context) {
      return TextButton(
        onPressed: () => entry = showSimpleNotification(
          const Text('message'),
          autoDismiss: false,
          context: context,
        ),
        child: const Text('show'),
      );
    })));
    await tester.tap(find.byType(TextButton));
    await tester.pump();
    expect(entry!.isShowing, isTrue);

    entry!.dismiss();
    expect(entry!.isShowing, isFalse);
    await tester.pumpAndSettle();
    expect(find.text('message'), findsNothing);
  });

  test('empty entry is not showing', () {
    expect(OverlaySupportEntry.empty().isShowing, isFalse);
  });
}
