public import IETF_RFC_9110

extension Medusa.Key {
    @frozen public struct Publishable: RawRepresentable, Hashable, Sendable {
        public let rawValue: String

        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }
}

extension Medusa.Key.Publishable: ExpressibleByStringLiteral {
    public init(stringLiteral value: String) {
        self.init(rawValue: value)
    }
}

extension Medusa.Key.Publishable: LosslessStringConvertible {
    public init(_ description: String) {
        self.init(rawValue: description)
    }

    public var description: String { rawValue }
}

extension Medusa.Key.Publishable {
    public static var field: IETF.RFC.`9110`.Field.Name { .init(unchecked: "x-publishable-api-key") }
}
