import 'package:flutter/material.dart';
import 'package:lychee_payment_sdk_test/PayWithLycheeScreen.dart';
import 'package:lychee_payment_sdk_test/lychee_payment_result.dart';

export 'package:lychee_payment_sdk_test/lychee_payment_result.dart';

class PaymentSDK {
  static Future<void> PayWithLychee(
      {required BuildContext context,
      required String amount,
      required String storeName,
      required String storeLogo,
      required LycheeSubmit onSubmit}) {
    return Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => PayWithLycheeScreen(
          amount: amount,
          storeName: storeName,
          storeLogo: storeLogo,
          onSubmit: onSubmit,
        ),
      ),
    );
  }
}
