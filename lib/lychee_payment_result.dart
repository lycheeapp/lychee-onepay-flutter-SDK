/// What your server said about a payment.
class LycheePaymentResult {
  /// Lychee took the money: your server got status 700.
  const LycheePaymentResult.paid()
      : isPaid = true,
        message = null;

  /// The payment was refused and no money moved. [message] is shown to the customer.
  const LycheePaymentResult.refused([this.message]) : isPaid = false;

  final bool isPaid;
  final String? message;
}

/// Sends the voucher [code] to your server, which signs the request and calls Lychee.
///
/// Throw when you do not know whether the money moved (no answer, or a server error).
typedef LycheeSubmit = Future<LycheePaymentResult> Function(String code);
