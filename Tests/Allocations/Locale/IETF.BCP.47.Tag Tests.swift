#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import IETF_BCP_47
    import Locale
    import Testing

    extension Allocations {
        @Test
        func `IETF.BCP.47.Tag.init(_:) parses the locale's text as a tag`() {
            Self.record("IETF.BCP.`47`.Tag.init(_:)", expected: 2) {
                do throws(IETF.BCP.`47`.Error) {
                    Benchmark.consume(try IETF.BCP.`47`.Tag(Locale.en))
                } catch {
                    Benchmark.consume(error)
                }
            }
        }
    }
#endif
