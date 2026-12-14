## 2.0.0

* **Breaking:** `PayWithLychee` no longer takes `secretKey`, `apiKey` or `deviceUDID`. Pass `onSubmit`
  and pay from your own server. Ask Lychee for a new API key: one that shipped in an app is no longer secret.
* A payment that got no answer is reported as not confirmed, not as failed.
* The Pay button is disabled while a payment is running.
* Builds on current Flutter again.

## 0.0.1

* TODO: Describe initial release.
