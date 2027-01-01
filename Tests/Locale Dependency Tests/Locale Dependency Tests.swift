#if Dependency
    import Dependency_Test_Support
    import Environment
    import Locale
    import Locale_Dependency
    import Standard_Library_Extensions_Test_Support
    import Testing

    extension Locale {
        @Suite(.dependencies, .hang)
        struct Dependency {
            @Suite struct Unit {}
        }
    }

    extension Locale.Dependency.Unit {

        @Test
        func `test mode resolves English`() {
            let locale = withDependencies(mode: .test) {
                Dependency(\.locale).wrappedValue
            }
            #expect(locale == .en)
        }

        @Test
        func `test mode resolves English as the only preferred locale`() {
            let locales = withDependencies(mode: .test) {
                Dependency(\.preferredLocales).wrappedValue
            }
            #expect(locales == [.en])
        }

        @Test
        func `preview mode resolves English`() {
            withDependencies(mode: .preview) {
                #expect(Dependency(\.locale).wrappedValue == .en)
                #expect(Dependency(\.preferredLocales).wrappedValue == [.en])
            }
        }

        @Test
        func `an overriding locale is read`() {
            let locale = withDependencies {
                $0.locale = .nl
            } operation: {
                Dependency(\.locale).wrappedValue
            }
            #expect(locale == .nl)
        }

        @Test
        func `overriding preferred locales keeps their order`() {
            let locales = withDependencies {
                $0.preferredLocales = [.fr, "pt-BR", .en]
            } operation: {
                Dependency(\.preferredLocales).wrappedValue
            }
            #expect(locales == [.fr, "pt-BR", .en])
        }
    }

    extension Locale.Dependency {
        @Suite struct Live {}
    }

    #if os(macOS) || os(Linux) || os(Windows)
        extension Locale.Dependency.Live {

            @Test
            func `the preferred locales are read from the environment, in order and once each`() async {
                await #expect(processExitsWith: .success) {
                    try Environment.write("LANGUAGE", to: "nl_NL.UTF-8:C:POSIX::not a tag:es_419:fr@euro:nl_NL")
                    try Environment.write("LC_ALL", to: "fr")
                    try Environment.write("LC_MESSAGES", to: "C")
                    try Environment.write("LANG", to: "en_US.UTF-8")
                    withDependencies(mode: .live) {
                        #expect(Dependency(\.preferredLocales).wrappedValue == ["nl-NL", .fr, "en-US"])
                        #expect(Dependency(\.locale).wrappedValue == "nl-NL")
                    }
                }
            }

            @Test
            func `an environment that names no locale resolves English`() async {
                await #expect(processExitsWith: .success) {
                    for name in ["LANGUAGE", "LC_ALL", "LC_MESSAGES", "LANG"] {
                        try Environment.write(name, to: "C")
                    }
                    withDependencies(mode: .live) {
                        #expect(Dependency(\.preferredLocales).wrappedValue == [])
                        #expect(Dependency(\.locale).wrappedValue == .en)
                    }
                }
            }

            @Test
            func `variables that are not set are passed over`() async {
                await #expect(processExitsWith: .success) {
                    for name in ["LANGUAGE", "LC_ALL", "LC_MESSAGES"] {
                        try Environment.write.unset(name)
                    }
                    try Environment.write("LANG", to: "pt_BR.UTF-8")
                    withDependencies(mode: .live) {
                        #expect(Dependency(\.preferredLocales).wrappedValue == ["pt-BR"])
                        #expect(Dependency(\.locale).wrappedValue == "pt-BR")
                    }
                }
            }
        }
    #endif
#endif
