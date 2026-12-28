public import JSON
public import JSON_Macros

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminFailedEventFilters: Hashable, Sendable, JSON.Coded {
        public var id: Medusa.AdminFailedEventFilters.Id?
        public var name: Medusa.AdminFailedEventFilters.Name?
        public var subscriberId: Medusa.AdminFailedEventFilters.SubscriberId?
        public var failedAt: Medusa.AdminFailedEventDateRange?

        public init(
            id: Medusa.AdminFailedEventFilters.Id? = nil,
            name: Medusa.AdminFailedEventFilters.Name? = nil,
            subscriberId: Medusa.AdminFailedEventFilters.SubscriberId? = nil,
            failedAt: Medusa.AdminFailedEventDateRange? = nil
        ) {
            self.id = id
            self.name = name
            self.subscriberId = subscriberId
            self.failedAt = failedAt
        }
    }
}

extension Medusa.AdminFailedEventFilters.Id {
    public static var coder: Medusa.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Medusa.AdminFailedEventFilters.Name {
    public static var coder: Medusa.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Medusa.AdminFailedEventFilters.SubscriberId {
    public static var coder: Medusa.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Medusa.AdminFailedEventFilters {
    public enum Id: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([String])
        case other(JSON)
    }
}

extension Medusa.AdminFailedEventFilters {
    public enum Name: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([String])
        case other(JSON)
    }
}

extension Medusa.AdminFailedEventFilters {
    public enum SubscriberId: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([String])
        case other(JSON)
    }
}
