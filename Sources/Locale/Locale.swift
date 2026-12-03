import BCP_47
import ISO_15924
import ISO_3166
import ISO_639

public struct Locale: Sendable, Equatable, Hashable {

    public let language: ISO.`639`.LanguageCode

    public let region: ISO.`3166`.Alpha2?

    public let script: ISO.`15924`.Alpha4?

    public init(
        language: ISO.`639`.LanguageCode,
        region: ISO.`3166`.Alpha2? = nil,
        script: ISO.`15924`.Alpha4? = nil
    ) {
        self.language = language
        self.region = region
        self.script = script
    }

    public init(
        language alpha2: ISO.`639`.Alpha2,
        region: ISO.`3166`.Alpha2? = nil,
        script: ISO.`15924`.Alpha4? = nil
    ) {
        self.init(
            language: ISO.`639`.LanguageCode(alpha2: alpha2, alpha3: ISO.`639`.Alpha3(alpha2)),
            region: region,
            script: script
        )
    }
}

extension Locale {

    /// Creates the locale a language tag names.
    ///
    /// Throws when the tag carries what a `Locale` cannot: a numeric region, variants, extensions or
    /// private use subtags. Dropping them would name a different locale.
    public init(_ tag: BCP47.Tag) throws(Locale.Error) {

        let language: ISO.`639`.LanguageCode
        switch tag.language {
        case .iso639(let code):
            language = code

        case .reserved(let code):
            do throws(ISO.`639`.Error) {
                language = try ISO.`639`.LanguageCode(code)
            } catch {
                throw .language(error)
            }
        }

        let region: ISO.`3166`.Alpha2?
        switch tag.region {
        case .none:
            region = nil

        case .alpha2(let alpha2):
            region = alpha2

        case .numeric(let numeric):
            throw .unsupportedRegion(numeric.value)

        case .area(let area):
            throw .unsupportedRegion(area.value)

        case .reserved(let code):
            throw .unsupportedRegion(code)
        }

        guard tag.variants.isEmpty else {
            throw .unsupportedVariants(tag.variants)
        }
        guard tag.extensions.isEmpty else {
            throw .unsupportedExtensions(tag.extensions)
        }
        guard tag.privateUse.isEmpty else {
            throw .unsupportedPrivateUse(tag.privateUse)
        }

        self.language = language
        self.script = tag.script
        self.region = region
    }

    public func languageTag() throws(BCP47.Error) -> BCP47.Tag {
        var tagString = language.description

        if let script {
            tagString += "-\(script.value)"
        }

        if let region {
            tagString += "-\(region.value.uppercased())"
        }

        return try BCP47.Tag(tagString)
    }
}

extension Locale: CustomStringConvertible {

    public var description: String {
        var result = language.description

        if let script {
            result += "-\(script.value)"
        }

        if let region {
            result += "-\(region.value.uppercased())"
        }

        return result
    }
}

extension Locale: Codable {
    public func encode(to encoder: any Encoder) throws {
        var container = encoder.singleValueContainer()
        try container.encode(description)
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.singleValueContainer()
        let string = try container.decode(String.self)
        let tag = try BCP47.Tag(string)
        try self.init(tag)
    }
}

extension Locale: ExpressibleByStringLiteral {

    public init(stringLiteral value: String) {
        do {
            let tag = try BCP47.Tag(value)
            try self.init(tag)
        } catch {
            preconditionFailure("Invalid locale string literal \"\(value)\": \(error)")
        }
    }
}
