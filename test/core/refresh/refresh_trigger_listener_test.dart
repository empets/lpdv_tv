import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lpdv_tv/core/refresh/refresh_trigger_listener.dart';

void main() {
  Widget wrap(Widget child) => MaterialApp(home: Scaffold(body: child));

  testWidgets('calls onRefresh when the trigger notifies', (tester) async {
    final trigger = ValueNotifier<int>(0);
    addTearDown(trigger.dispose);
    var calls = 0;

    await tester.pumpWidget(
      wrap(
        RefreshTriggerListener(
          trigger: trigger,
          onRefresh: (_) => calls++,
          child: const Text('content'),
        ),
      ),
    );

    trigger.value++;
    await tester.pump();
    expect(calls, 1);

    trigger.value++;
    await tester.pump();
    expect(calls, 2);
  });

  testWidgets('subscribes to a new trigger when it changes', (tester) async {
    final first = ValueNotifier<int>(0);
    final second = ValueNotifier<int>(0);
    addTearDown(first.dispose);
    addTearDown(second.dispose);
    var calls = 0;

    Widget build(ValueNotifier<int> trigger) => wrap(
      RefreshTriggerListener(
        trigger: trigger,
        onRefresh: (_) => calls++,
        child: const Text('content'),
      ),
    );

    await tester.pumpWidget(build(first));
    await tester.pumpWidget(build(second));

    first.value++;
    await tester.pump();
    expect(calls, 0);

    second.value++;
    await tester.pump();
    expect(calls, 1);
  });

  testWidgets('does nothing without a trigger', (tester) async {
    var calls = 0;

    await tester.pumpWidget(
      wrap(
        RefreshTriggerListener(
          trigger: null,
          onRefresh: (_) => calls++,
          child: const Text('content'),
        ),
      ),
    );

    await tester.pump();
    expect(calls, 0);
  });
}
