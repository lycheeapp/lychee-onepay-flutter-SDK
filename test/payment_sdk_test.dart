import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lychee_payment_sdk_test/payment_sdk.dart';

void main() {
  final sent = <String>[];

  setUp(sent.clear);

  Future<void> open(WidgetTester tester, LycheeSubmit onSubmit) async {
    await tester.pumpWidget(MaterialApp(
      home: Builder(
        builder: (context) => TextButton(
          onPressed: () => PaymentSDK.PayWithLychee(
              context: context,
              amount: '99.99',
              storeName: 'Test Store',
              storeLogo: '',
              onSubmit: (code) {
                sent.add(code);
                return onSubmit(code);
              }),
          child: const Text('open'),
        ),
      ),
    ));
    await tester.tap(find.text('open'));
    await settle(tester);
  }

  testWidgets('shows success only when the server says paid', (tester) async {
    await open(tester, (_) async => const LycheePaymentResult.paid());
    await pay(tester, ' ABC123 ');

    expect(find.text('Payment Success!'), findsOneWidget);
    expect(sent, ['ABC123']);
  });

  testWidgets('shows the server message when refused', (tester) async {
    await open(tester,
        (_) async => const LycheePaymentResult.refused('Voucher already used'));
    await pay(tester, 'ABC123');

    expect(find.text('Voucher already used'), findsOneWidget);
    expect(find.text('Payment Success!'), findsNothing);
  });

  testWidgets('says not confirmed when there is no answer', (tester) async {
    await open(tester, (_) async => throw Exception('offline'));
    await pay(tester, 'ABC123');

    expect(find.textContaining('could not confirm'), findsOneWidget);
    expect(find.text('Payment Success!'), findsNothing);
  });

  testWidgets('cannot be paid twice while waiting', (tester) async {
    final answer = Completer<LycheePaymentResult>();
    await open(tester, (_) => answer.future);
    await pay(tester, 'ABC123');

    expect(find.text('Paying...'), findsOneWidget);
    await tester.tap(find.byType(ElevatedButton));
    await tester.pump();
    expect(sent, ['ABC123']);

    answer.complete(const LycheePaymentResult.paid());
    await settle(tester);
    expect(find.text('Payment Success!'), findsOneWidget);
  });
}

Future<void> pay(WidgetTester tester, String code) async {
  await tester.enterText(find.byType(TextField), code);
  await tester.pump();
  await tester.tap(find.byType(ElevatedButton));
  await settle(tester);
}

// The logos never load in a test, so their spinners would keep pumpAndSettle waiting.
Future<void> settle(WidgetTester tester) async {
  for (var i = 0; i < 5; i++) {
    await tester.pump(const Duration(milliseconds: 200));
  }
}
