import Slowness
import Testing

enum `Slowness Tests` {}

extension `Slowness Tests` {
    @Suite struct `Slowness is a kind of quantity in seconds per metre` {
        @Test func `Its dimension is length: -1, time: 1`() {
            #expect(Slowness.dimension == Quantity.Dimension(length: -1, time: 1))
        }

        @Test func `An amount given in seconds per metre keeps its scalar`() {
            #expect(Slowness.amount(2.5).underlying == 2.5)
        }
    }

    @Suite struct `A slowness is the reciprocal of a velocity` {
        @Test func `Its dimension balances`() throws {
            #expect(try Slowness.dimension == Quantity.Dimension.one / Velocity.dimension)
        }

        @Test func `A velocity's slowness, and back`() {
            #expect(Velocity.amount(4.0).slowness == Slowness.amount(0.25))
            #expect(Slowness.amount(0.25).velocity == Velocity.amount(4.0))
        }
    }
}
