public import JSON
public import JSON_Macros

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthProvider: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var identifier: String
        public var displayName: String
        public var flow: Medusa.AuthProvider.Flow

        public init(id: String, identifier: String, displayName: String, flow: Medusa.AuthProvider.Flow) {
            self.id = id
            self.identifier = identifier
            self.displayName = displayName
            self.flow = flow
        }
    }
}

extension Medusa.AuthProvider.Flow {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "credentials": .credentials
            case "redirect": .redirect
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .credentials: "credentials"
        case .redirect: "redirect"
        case .other(let value): value
        }
    }
}

extension Medusa.AuthProvider {
    public enum Flow: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case credentials
        case redirect
        case other(String)
    }
}
