#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Dependency
    import Locale
    import Locale_Dependency
    import Testing

    extension Allocations {
        @Test
        func `Dependency.Values.locale keeps a set locale`() {
            var values = __Dependency.Values()
            // CEILING: the values keep a key's value in a box, as Dependency.Values.subscript(_: K.Type) does.
            Self.record("Dependency.Values.locale", expected: 1) {
                values.locale = .nl
                Benchmark.consume(values.locale)
            }
        }

        @Test
        func `Dependency.Values.preferredLocales keeps set locales in order`() {
            var values = __Dependency.Values()
            let locales: [Locale] = [.fr, .en]
            // CEILING: the values keep a key's value in a box, as Dependency.Values.subscript(_: K.Type) does.
            Self.record("Dependency.Values.preferredLocales", expected: 1) {
                values.preferredLocales = locales
                Benchmark.consume(values.preferredLocales)
            }
        }
    }
#endif
