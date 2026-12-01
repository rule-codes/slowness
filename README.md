# slowness

Use this package when a value is a slowness: time per length, the reciprocal of a speed, such as a contact's Hunt–Crossley damping. Start from `Slowness`, a kind of quantity of swift-quantity, and make an amount with `Slowness.amount(_:)`; it is a `Slowness.Value<Scalar>`, a `Tagged<Slowness, Scalar>`.

## Laws

- An amount of slowness is stored in seconds per metre, the coherent SI unit, and is laid out exactly as its scalar.
- Its dimension is length: -1, time: 1 (exponents of the base dimensions).
- Amounts of slowness add, scale and compare as swift-quantity gives every kind; they never mix with another kind, even one of the same dimension.
- A velocity's `slowness` is 1 / v, and a slowness's `velocity` is 1 / s. They are named, since a bare number divided by a quantity makes every division ambiguous where quantities are in scope.
