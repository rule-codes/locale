import BCP_47

extension BCP47.Tag {

    /// Creates the language tag a locale names: its language, then its script, then its region.
    public init(_ locale: Locale) throws(BCP47.Error) {
        try self.init(locale.description)
    }
}
