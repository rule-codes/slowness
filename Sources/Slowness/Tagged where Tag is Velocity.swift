public import Quantity

extension Tagged::Tagged where Tag == Velocity, Underlying: FloatingPoint {
    /// The slowness of this velocity, s = 1 / v.
    @inlinable
    public var slowness: Slowness.Value<Underlying> { Slowness.amount(1 / underlying) }
}
