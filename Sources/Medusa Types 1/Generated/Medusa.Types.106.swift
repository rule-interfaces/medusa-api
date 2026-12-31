public import JSON
public import JSON_Macros

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminUpdateShippingOptionRule: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var `operator`: Medusa.AdminUpdateShippingOptionRule.Operator
        public var attribute: String
        public var value: Medusa.AdminUpdateShippingOptionRule.Value

        public init(id: String, operator: Medusa.AdminUpdateShippingOptionRule.Operator, attribute: String, value: Medusa.AdminUpdateShippingOptionRule.Value) {
            self.id = id
            self.`operator` = `operator`
            self.attribute = attribute
            self.value = value
        }
    }
}

extension Medusa.AdminUpdateShippingOptionRule.Operator {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "gt": .gt
            case "lt": .lt
            case "eq": .eq
            case "ne": .ne
            case "in": .`in`
            case "lte": .lte
            case "gte": .gte
            case "nin": .nin
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .gt: "gt"
        case .lt: "lt"
        case .eq: "eq"
        case .ne: "ne"
        case .`in`: "in"
        case .lte: "lte"
        case .gte: "gte"
        case .nin: "nin"
        case .other(let value): value
        }
    }
}

extension Medusa.AdminUpdateShippingOptionRule.Value {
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

extension Medusa.AdminUpdateShippingOptionRule {
    public enum Operator: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case gt
        case lt
        case eq
        case ne
        case `in`
        case lte
        case gte
        case nin
        case other(String)
    }
}

extension Medusa.AdminUpdateShippingOptionRule {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([String])
        case other(JSON)
    }
}
