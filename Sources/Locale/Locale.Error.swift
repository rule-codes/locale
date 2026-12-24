import IETF_BCP_47
import ISO_639

extension Locale {

    @frozen public enum Error: Swift::Error, Equatable {

        case language(ISO.`639`.Error)

        case unsupportedTag(IETF.BCP.`47`.Tag)

        case unsupportedExtendedLanguages([String])

        case unsupportedScript(String)

        case unsupportedRegion(String)

        case unsupportedVariants([String])

        case unsupportedExtensions([IETF.BCP.`47`.Tag.Extension])

        case unsupportedPrivateUse([String])
    }
}

extension Locale.Error: Swift.Hashable {}
