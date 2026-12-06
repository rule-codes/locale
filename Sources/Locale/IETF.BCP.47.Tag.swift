import IETF_BCP_47

extension IETF.BCP.`47`.Tag {

    /// Creates the language tag a locale names: its language, then its script, then its region.
    public init(_ locale: Locale) throws(IETF.BCP.`47`.Error) {
        try self.init(locale.description)
    }
}
