#if Dependency
    public import Dependency
    public import Locale

    extension Dependency.Values {

        public var locale: Locale {
            get { self[Locale.Key.self] }
            set { self[Locale.Key.self] = newValue }
        }

        public var preferredLocales: [Locale] {
            get { self[Locale.Preferred.self] }
            set { self[Locale.Preferred.self] = newValue }
        }
    }
#endif
