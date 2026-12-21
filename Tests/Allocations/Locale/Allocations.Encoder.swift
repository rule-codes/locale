#if (os(macOS) || os(Linux)) && !DEBUG
    extension Allocations {
        struct Encoder: Swift.Encoder {
            var codingPath: [any CodingKey] { [] }

            var userInfo: [CodingUserInfoKey: Any] { [:] }

            func container<Key: CodingKey>(keyedBy type: Key.Type) -> KeyedEncodingContainer<Key> {
                preconditionFailure("a counted value encodes one single value")
            }

            func unkeyedContainer() -> any UnkeyedEncodingContainer {
                preconditionFailure("a counted value encodes one single value")
            }

            func singleValueContainer() -> any SingleValueEncodingContainer {
                Single()
            }
        }
    }

    extension Allocations.Encoder {
        struct Single: SingleValueEncodingContainer {
            var codingPath: [any CodingKey] { [] }

            mutating func encodeNil() throws {}

            mutating func encode(_ value: Bool) throws {}

            mutating func encode(_ value: String) throws {}

            mutating func encode(_ value: Double) throws {}

            mutating func encode(_ value: Float) throws {}

            mutating func encode(_ value: Int) throws {}

            mutating func encode(_ value: Int8) throws {}

            mutating func encode(_ value: Int16) throws {}

            mutating func encode(_ value: Int32) throws {}

            mutating func encode(_ value: Int64) throws {}

            mutating func encode(_ value: UInt) throws {}

            mutating func encode(_ value: UInt8) throws {}

            mutating func encode(_ value: UInt16) throws {}

            mutating func encode(_ value: UInt32) throws {}

            mutating func encode(_ value: UInt64) throws {}

            mutating func encode<T: Encodable>(_ value: T) throws {
                try value.encode(to: Allocations.Encoder())
            }
        }
    }
#endif
