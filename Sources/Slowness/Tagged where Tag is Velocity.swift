public import Quantity

extension Tagged::Tagged where Tag == Velocity, Underlying: FloatingPoint {
    @inlinable
    public var slowness: Slowness.Value<Underlying> { Slowness.amount(1 / underlying) }
}
