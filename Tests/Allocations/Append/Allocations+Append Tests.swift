#if (os(macOS) || os(Linux)) && !DEBUG
    import Append
    import Benchmark
    import Testing

    extension Allocations {
        @Test
        func `Append.init<each Element>()`() {
            Self.record("Append.init<each Element>()", expected: 0) {
                let append = Append<(Int, String), Bool, (Int, String, Bool), Never>()
                Benchmark.consume(append((42, "answer"), true))
            }
        }
    }
#endif
