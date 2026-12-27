#if Dependency
    import Dependency
    import Environment
    import IETF_BCP_47
    import Locale

    extension Locale {
        internal enum Preferred: Dependency.Key {
        }
    }

    extension Locale.Preferred {
        typealias Value = [Locale]

        static var liveValue: [Locale] {
            var result: [Locale] = []
            for name in ["LANGUAGE", "LC_ALL", "LC_MESSAGES", "LANG"] {
                guard let value = Environment.read(name) else { continue }
                for entry in value.split(separator: ":") {
                    guard let locale = Locale(posix: entry), !result.contains(locale) else { continue }
                    result.append(locale)
                }
            }
            return result
        }

        static var testValue: [Locale] { [.en] }

        static var previewValue: [Locale] { [.en] }
    }

    extension Locale {
        fileprivate init?(posix name: Substring) {
            let base = name.prefix { $0 != "." && $0 != "@" }
            guard !base.isEmpty, base != "C", base != "POSIX" else { return nil }
            let tag: IETF.BCP.`47`.Tag
            do throws(IETF.BCP.`47`.Error) {
                tag = try IETF.BCP.`47`.Tag(String(base.lazy.map { $0 == "_" ? "-" : $0 }))
            } catch {
                return nil
            }
            do throws(Locale.Error) {
                try self.init(tag)
            } catch {
                return nil
            }
        }
    }
#endif
