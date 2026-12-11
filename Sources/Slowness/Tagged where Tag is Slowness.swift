public import Quantity

extension Tagged::Tagged where Tag == Slowness, Underlying: FloatingPoint {
    @inlinable
    public var velocity: Velocity.Value<Underlying> { Velocity.amount(1 / underlying) }
}
