import IETF_BCP_47

extension IETF.BCP.`47`.Tag {

    public init(_ locale: Locale) throws(IETF.BCP.`47`.Error) {
        try self.init(locale.description)
    }
}
