#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import IETF_BCP_47
    import ISO_15924
    import ISO_3166_1
    import ISO_639
    import Locale
    import Testing

    extension Allocations {
        @Test
        func `Locale.init(language:region:script:) from a language code stores its parts`() {
            let language = ISO.`639`.LanguageCode(alpha3: .eng)
            Self.record(
                "Locale.init(language: ISO.`639`.LanguageCode, region: ISO.`3166`.`1`.Alpha2?, script: ISO.`15924`.Alpha4?)",
                expected: 0
            ) {
                Benchmark.consume(Locale(language: language, region: nil, script: nil))
            }
        }

        @Test
        func `Locale.init(language:region:script:) from an Alpha2 looks up its Alpha3`() {
            Self.record(
                "Locale.init(language: ISO.`639`.Alpha2, region: ISO.`3166`.`1`.Alpha2?, script: ISO.`15924`.Alpha4?)",
                expected: 0
            ) {
                Benchmark.consume(Locale(language: ISO.`639`.Alpha2.en, region: nil, script: nil))
            }
        }

        @Test
        func `Locale.init(_:) takes the parts of a parsed tag`() throws {
            let tag = try IETF.BCP.`47`.Tag("zh-Hans-CN")
            Self.record("Locale.init(_:)", expected: 0) {
                do throws(Locale.Error) {
                    Benchmark.consume(try Locale(tag))
                } catch {
                    Benchmark.consume(error)
                }
            }
        }

        @Test
        func `Locale.init(stringLiteral:) parses its text as a tag`() {
            Self.record("Locale.init(stringLiteral:)", expected: 1) {
                Benchmark.consume(Locale(stringLiteral: "zh-Hans-CN"))
            }
        }

        @Test
        func `Locale.encode(to:) writes its description`() {
            let locale: Locale = "zh-Hans-CN"
            Self.record("Locale.encode(to:)", expected: 0) {
                do {
                    Benchmark.consume(try locale.encode(to: Allocations.Encoder()))
                } catch {}
            }
        }

        @Test
        func `Locale.init(from:) parses the decoded text as a tag`() {
            Self.record("Locale.init(from:)", expected: 1) {
                do {
                    Benchmark.consume(try Locale(from: Allocations.Decoder(text: "zh-Hans-CN")))
                } catch {}
            }
        }
    }
#endif
