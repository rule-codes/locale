#if (os(macOS) || os(Linux)) && !DEBUG
    extension Allocations {
        struct Decoder: Swift.Decoder {
            let text: String

            var codingPath: [any CodingKey] { [] }

            var userInfo: [CodingUserInfoKey: Any] { [:] }

            func container<Key: CodingKey>(keyedBy type: Key.Type) throws -> KeyedDecodingContainer<Key> {
                throw Mismatch()
            }

            func unkeyedContainer() throws -> any UnkeyedDecodingContainer {
                throw Mismatch()
            }

            func singleValueContainer() throws -> any SingleValueDecodingContainer {
                Single(text: text)
            }
        }
    }

    extension Allocations.Decoder {
        struct Mismatch: Swift.Error {}

        struct Single: SingleValueDecodingContainer {
            let text: String

            var codingPath: [any CodingKey] { [] }

            func decodeNil() -> Bool { false }

            func decode(_ type: Bool.Type) throws -> Bool { throw Mismatch() }

            func decode(_ type: String.Type) throws -> String { text }

            func decode(_ type: Double.Type) throws -> Double { throw Mismatch() }

            func decode(_ type: Float.Type) throws -> Float { throw Mismatch() }

            func decode(_ type: Int.Type) throws -> Int {
                guard let value = Int(text) else { throw Mismatch() }
                return value
            }

            func decode(_ type: Int8.Type) throws -> Int8 { throw Mismatch() }

            func decode(_ type: Int16.Type) throws -> Int16 { throw Mismatch() }

            func decode(_ type: Int32.Type) throws -> Int32 { throw Mismatch() }

            func decode(_ type: Int64.Type) throws -> Int64 { throw Mismatch() }

            func decode(_ type: UInt.Type) throws -> UInt { throw Mismatch() }

            func decode(_ type: UInt8.Type) throws -> UInt8 { throw Mismatch() }

            func decode(_ type: UInt16.Type) throws -> UInt16 { throw Mismatch() }

            func decode(_ type: UInt32.Type) throws -> UInt32 { throw Mismatch() }

            func decode(_ type: UInt64.Type) throws -> UInt64 { throw Mismatch() }

            func decode<T: Decodable>(_ type: T.Type) throws -> T {
                try T(from: Allocations.Decoder(text: text))
            }
        }
    }
#endif
