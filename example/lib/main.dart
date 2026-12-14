import 'package:flutter/material.dart';
import 'package:lychee_payment_sdk_test/payment_sdk.dart';

void main() => runApp(const PaymentApp());

class PaymentApp extends StatelessWidget {
  const PaymentApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'Payment SDK Demo',
      home: PaymentHomePage(),
    );
  }
}

class PaymentHomePage extends StatelessWidget {
  const PaymentHomePage({super.key});

  // A real app sends the code to its own server, which signs the request, calls Lychee and
  // answers. This sample only pretends to.
  Future<LycheePaymentResult> _payThroughMyServer(String code) async {
    await Future<void>.delayed(const Duration(seconds: 1));
    return code == 'ABC123'
        ? const LycheePaymentResult.paid()
        : const LycheePaymentResult.refused('Try the sample code ABC123');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Payment SDK Demo'),
      ),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            PaymentSDK.PayWithLychee(
                context: context,
                amount: '1.55', //total amount
                storeName: 'Mart.ps', //store name
                storeLogo:
                    'https://s3.us-west-2.amazonaws.com/storetest.lycheeapp.org/laychee.png', //store logo
                onSubmit: _payThroughMyServer);
          },
          child: const Text('Open Payment Dialog'),
        ),
      ),
    );
  }
}
