public enum Slowness {}

extension Slowness: Quantity.Kind {
    public static var dimension: Quantity.Dimension { Quantity.Dimension(length: -1, time: 1) }
}

extension Slowness {
    public typealias Value<Scalar> = Tagged<Slowness, Scalar>
}
