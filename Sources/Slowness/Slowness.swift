/// Slowness: time per length, the reciprocal of a speed, such as a contact's Hunt–Crossley damping, stored in
/// seconds per metre.
public enum Slowness {}

extension Slowness: Quantity.Kind {
    public static var dimension: Quantity.Dimension { Quantity.Dimension(length: -1, time: 1) }
}

extension Slowness {
    /// An amount of slowness, its scalar in seconds per metre.
    public typealias Value<Scalar> = Tagged<Slowness, Scalar>
}
