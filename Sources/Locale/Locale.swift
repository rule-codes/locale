import IETF_BCP_47
import ISO_15924
import ISO_3166_1
import ISO_639

@frozen public struct Locale: Equatable, Hashable {

    public let language: ISO.`639`.LanguageCode

    public let region: ISO.`3166`.`1`.Alpha2?

    public let script: ISO.`15924`.Alpha4?

    public init(
        language: ISO.`639`.LanguageCode,
        region: ISO.`3166`.`1`.Alpha2? = nil,
        script: ISO.`15924`.Alpha4? = nil
    ) {
        self.language = language
        self.region = region
        self.script = script
    }

    public init(
        language alpha2: ISO.`639`.Alpha2,
        region: ISO.`3166`.`1`.Alpha2? = nil,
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

    public init(_ tag: IETF.BCP.`47`.Tag) throws(Locale.Error) {

        let language: ISO.`639`.LanguageCode
        switch tag.language {
        case .none:
            throw .unsupportedTag(tag)

        case .some(.iso639(let code)):
            language = code

        case .some(.other(let code)):
            do throws(ISO.`639`.Error) {
                language = try ISO.`639`.LanguageCode(code.value)
            } catch {
                throw .language(error)
            }
        }

        guard tag.extendedLanguages.isEmpty else {
            throw .unsupportedExtendedLanguages(tag.extendedLanguages)
        }

        let script: ISO.`15924`.Alpha4?
        switch tag.script {
        case .none:
            script = nil

        case .some(.iso15924(let code)):
            script = code

        case .some(.other(let code)):
            throw .unsupportedScript(code.value)
        }

        let region: ISO.`3166`.`1`.Alpha2?
        switch tag.region {
        case .none:
            region = nil

        case .some(.alpha2(let alpha2)):
            region = alpha2

        case .some(.numeric(let numeric)):
            throw .unsupportedRegion(numeric.value)

        case .some(.area(let area)):
            throw .unsupportedRegion(area.value)

        case .some(.other(let code)):
            throw .unsupportedRegion(code.value)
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
        self.script = script
        self.region = region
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

#if !hasFeature(Embedded)
    extension Locale: Codable {
        public func encode(to encoder: any Encoder) throws {
            var container = encoder.singleValueContainer()
            try container.encode(description)
        }

        public init(from decoder: any Decoder) throws {
            let container = try decoder.singleValueContainer()
            let string = try container.decode(String.self)
            let tag = try IETF.BCP.`47`.Tag(string)
            try self.init(tag)
        }
    }
#endif

extension Locale: ExpressibleByStringLiteral {

    public init(stringLiteral value: String) {
        let tag: IETF.BCP.`47`.Tag
        do throws(IETF.BCP.`47`.Error) {
            tag = try IETF.BCP.`47`.Tag(value)
        } catch {
            preconditionFailure("Invalid locale string literal \"\(value)\": \(error)")
        }
        do throws(Locale.Error) {
            try self.init(tag)
        } catch {
            preconditionFailure("Invalid locale string literal \"\(value)\": \(error)")
        }
    }
}

extension Locale {

    public static let en = Locale(language: .en)

    public static let es = Locale(language: .es)

    public static let fr = Locale(language: .fr)

    public static let de = Locale(language: .de)

    public static let it = Locale(language: .it)

    public static let pt = Locale(language: .pt)

    public static let nl = Locale(language: .nl)

    public static let ru = Locale(language: .ru)

    public static let zh = Locale(language: .zh)

    public static let ja = Locale(language: .ja)

    public static let ko = Locale(language: .ko)

    public static let ar = Locale(language: .ar)

    public static let hi = Locale(language: .hi)

    public static let pl = Locale(language: .pl)

    public static let tr = Locale(language: .tr)

    public static let vi = Locale(language: .vi)

    public static let th = Locale(language: .th)

    public static let sv = Locale(language: .sv)

    public static let da = Locale(language: .da)

    public static let no = Locale(language: .no)

    public static let fi = Locale(language: .fi)

    public static let el = Locale(language: .el)

    public static let he = Locale(language: .he)

    public static let id = Locale(language: .id)

    public static let ms = Locale(language: .ms)

    public static let cs = Locale(language: .cs)

    public static let ro = Locale(language: .ro)

    public static let hu = Locale(language: .hu)

    public static let uk = Locale(language: .uk)

    public static let ca = Locale(language: .ca)

    public static let hr = Locale(language: .hr)

    public static let sk = Locale(language: .sk)

    public static let bg = Locale(language: .bg)

    public static let sr = Locale(language: .sr)

    public static let sl = Locale(language: .sl)

    public static let lt = Locale(language: .lt)

    public static let lv = Locale(language: .lv)

    public static let et = Locale(language: .et)
}
