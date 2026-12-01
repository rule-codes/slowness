public import Quantity

extension Tagged::Tagged where Tag == Slowness, Underlying: FloatingPoint {
    /// The velocity of which this is the slowness, v = 1 / s.
    @inlinable
    public var velocity: Velocity.Value<Underlying> { Velocity.amount(1 / underlying) }
}
