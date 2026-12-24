import Locale
import Testing

import struct Foundation.Data
import class Foundation.JSONDecoder
import class Foundation.JSONEncoder

enum `Locale Tests` {}

extension `Locale Tests` {
    @Suite
    struct `Locale boundaries` {
        @Test(arguments: ["en", "en-US", "zh-Hans", "zh-Hans-CN", "pt-BR"])
        func `a tag round trips through its description`(tag: String) {
            #expect(Locale(stringLiteral: tag).description == tag)
        }

        @Test
        func `a lowercase region is written uppercase`() {
            #expect(Locale(stringLiteral: "en-us").description == "en-US")
        }

        @Test
        func `a locale round trips through its language tag`() throws {
            let locale: Locale = "zh-Hans-CN"
            #expect(try Locale(IETF.BCP.`47`.Tag(locale)) == locale)
        }

        @Test
        func `a locale round trips through JSON`() throws {
            let locale: Locale = "pt-BR"
            let data = try JSONEncoder().encode(locale)
            #expect(String(decoding: data, as: UTF8.self) == #""pt-BR""#)
            #expect(try JSONDecoder().decode(Locale.self, from: data) == locale)
        }

        @Test
        func `a two and a three letter language code give the same locale`() throws {
            #expect(try Locale(IETF.BCP.`47`.Tag("en")) == Locale(IETF.BCP.`47`.Tag("eng")))
            #expect(Locale(language: .en) == Locale.en)
        }

        @Test
        func `a numeric region is rejected instead of dropped`() throws {
            let tag = try IETF.BCP.`47`.Tag("es-419")
            #expect(throws: Locale.Error.unsupportedRegion("419")) { try Locale(tag) }
        }

        @Test(arguments: ["en-DG", "sq-XK"])
        func `a reserved region is rejected instead of dropped`(text: String) throws {
            let tag = try IETF.BCP.`47`.Tag(text)
            #expect(throws: Locale.Error.unsupportedRegion(String(text.suffix(2)))) { try Locale(tag) }
        }

        @Test(arguments: ["x-private", "i-klingon", "zh-min-nan"])
        func `a tag without a primary language is rejected`(text: String) throws {
            let tag = try IETF.BCP.`47`.Tag(text)
            #expect(throws: Locale.Error.unsupportedTag(tag)) { try Locale(tag) }
        }

        @Test
        func `an extended language is rejected instead of dropped`() throws {
            let tag = try IETF.BCP.`47`.Tag("zh-yue-HK")
            #expect(throws: Locale.Error.unsupportedExtendedLanguages(["yue"])) { try Locale(tag) }
        }

        @Test
        func `a script the table does not list is rejected`() throws {
            let tag = try IETF.BCP.`47`.Tag("en-Xxxx")
            #expect(throws: Locale.Error.unsupportedScript("Xxxx")) { try Locale(tag) }
        }

        @Test
        func `variants are rejected instead of dropped`() throws {
            let tag = try IETF.BCP.`47`.Tag("de-DE-1901")
            #expect(throws: Locale.Error.unsupportedVariants(["1901"])) { try Locale(tag) }
        }

        @Test(arguments: ["en-US-u-ca-gregory", "en-x-private"])
        func `extensions and private use are rejected instead of dropped`(tag: String) throws {
            let tag = try IETF.BCP.`47`.Tag(tag)
            #expect(throws: Locale.Error.self) { try Locale(tag) }
        }

        @Test
        func `decoding a tag with a numeric region throws`() {
            #expect(throws: (any Swift.Error).self) {
                try JSONDecoder().decode(Locale.self, from: Data(#""es-419""#.utf8))
            }
        }

        @Test
        func `decoding an invalid tag throws`() {
            #expect(throws: (any Swift.Error).self) {
                try JSONDecoder().decode(Locale.self, from: Data(#""not a tag!""#.utf8))
            }
        }
    }
}
