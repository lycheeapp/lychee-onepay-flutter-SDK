# Lychee Payment SDK

A payment screen where your customer types a OnePay voucher code. **Your server** does the payment.

## How it works

```
This screen                   Your server                      Lychee
    |  onSubmit(code)               |                               |
    |------------------------------>|  sign, POST /public/one-pay/pay
    |                               |------------------------------>|
    |                               |<------------------------------|
    |   paid / refused              |                               |
    |<------------------------------|                               |
```

The SDK never sees your API key or secret. Keep both on your server: anything inside an app can be read by
whoever has the app. Ask Lychee for the OnePay merchant API guide (server to server) to write the server part.

## Installation

```yaml
dependencies:
  lychee_payment_sdk_test:
    git:
      url: https://github.com/lycheeapp/lychee-onepay-flutter-SDK.git
```

## Usage

```dart
import 'package:lychee_payment_sdk_test/payment_sdk.dart';

PaymentSDK.PayWithLychee(
  context: context,
  amount: '200',                        // shown to the customer
  storeName: 'Your Store',
  storeLogo: 'https://example.com/logo.png',
  onSubmit: (code) async {
    final response = await http.post(   // your own server
      Uri.parse('https://your-server.example.com/checkout/lychee-pay'),
      body: {'orderId': orderId, 'code': code},
    );
    if (response.statusCode != 200) throw Exception('Payment not confirmed');
    final body = jsonDecode(response.body);
    return body['paid'] == true
        ? const LycheePaymentResult.paid()
        : LycheePaymentResult.refused(body['message']);
  },
);
```

## Parameters

| Name | |
|---|---|
| `context` | The current `BuildContext`. |
| `amount` | The amount shown, in ILS, as a `String`. |
| `storeName` | Your store name. |
| `storeLogo` | URL of your store's logo. |
| `onSubmit(code)` | Pays through your server and returns a `LycheePaymentResult`. |

| `onSubmit` | The customer sees |
|---|---|
| returns `LycheePaymentResult.paid()` | The success screen |
| returns `LycheePaymentResult.refused(message)` | Your message under the code |
| throws | The payment could not be confirmed, check with the store |

Throw when you do not know whether the money moved (no answer, or a server error).

## On your server

- **Take the amount from your own order**, never from what the app sends.
- Answer "paid" only when Lychee answers status `700`.
- Use one `Idempotency-Key` per order. When you got no answer, or an HTTP 500, send the payment again with the
  same key, amount and code; it is not charged twice.

## Upgrading from 0.0.x

Remove `secretKey`, `apiKey` and `deviceUDID`, add `onSubmit`, and **ask Lychee for a new API key**: a secret
that shipped inside an app is no longer secret. Lychee stops accepting the old signature after 30 June 2027.
