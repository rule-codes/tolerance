#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import Tolerance

    extension Allocations {
        @Test
        func `Tolerance.contains(_:_:)`() throws {
            let tolerance = try Tolerance<Double>(absolute: 0.5, relative: 0.25)
            Self.record("Tolerance.contains(_:_:)", expected: 0) {
                Benchmark.consume(tolerance.contains(1, 1.25))
            }
        }
    }
#endif
