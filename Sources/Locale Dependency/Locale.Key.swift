#if Dependency
    import Dependency
    import Locale

    extension Locale {
        internal enum Key: Dependency.Key {
        }
    }

    extension Locale.Key {
        typealias Value = Locale

        static var liveValue: Locale { Locale.Preferred.liveValue.first ?? .en }

        static var testValue: Locale { .en }

        static var previewValue: Locale { .en }
    }
#endif
