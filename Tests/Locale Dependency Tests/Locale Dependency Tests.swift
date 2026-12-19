#if Dependency
    import Dependency_Test_Support
    import Locale
    import Locale_Dependency
    import Testing

    extension Locale {
        @Suite(.dependencies, .timeLimit(.minutes(1)))
        struct Dependency {
            @Suite struct Unit {}
        }
    }

    extension Locale.Dependency.Unit {

        @Test
        func `test mode resolves English`() {
            let locale = withDependencies(mode: .test) {
                @Dependency(\.locale) var locale
                return locale
            }
            #expect(locale == .en)
        }

        @Test
        func `test mode resolves English as the only preferred locale`() {
            let locales = withDependencies(mode: .test) {
                @Dependency(\.preferredLocales) var locales
                return locales
            }
            #expect(locales == [.en])
        }

        @Test
        func `an overriding locale is read`() {
            let locale = withDependencies {
                $0.locale = .nl
            } operation: {
                @Dependency(\.locale) var locale
                return locale
            }
            #expect(locale == .nl)
        }

        @Test
        func `overriding preferred locales keeps their order`() {
            let locales = withDependencies {
                $0.preferredLocales = [.fr, "pt-BR", .en]
            } operation: {
                @Dependency(\.preferredLocales) var locales
                return locales
            }
            #expect(locales == [.fr, "pt-BR", .en])
        }
    }
#endif
