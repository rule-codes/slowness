#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Slowness
    import Testing

    extension Allocations {
        @Test
        func `Tagged slowness`() {
            let velocity = Velocity.amount(4.0)
            Self.record("Tagged::Tagged.slowness", expected: 0) { Benchmark.consume(velocity.slowness) }
        }

        @Test
        func `Tagged velocity`() {
            let slowness = Slowness.amount(0.25)
            Self.record("Tagged::Tagged.velocity", expected: 0) { Benchmark.consume(slowness.velocity) }
        }
    }
#endif
