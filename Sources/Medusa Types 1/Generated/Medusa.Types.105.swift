public import JSON
public import JSON_Macros

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminCreateShippingOptionRule: Hashable, Sendable, JSON.Coded {
        public var `operator`: Medusa.AdminCreateShippingOptionRule.Operator
        public var attribute: String
        public var value: Medusa.AdminCreateShippingOptionRule.Value

        public init(operator: Medusa.AdminCreateShippingOptionRule.Operator, attribute: String, value: Medusa.AdminCreateShippingOptionRule.Value) {
            self.`operator` = `operator`
            self.attribute = attribute
            self.value = value
        }
    }
}

extension Medusa.AdminCreateShippingOptionRule.Operator {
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

extension Medusa.AdminCreateShippingOptionRule.Value {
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

extension Medusa.AdminCreateShippingOptionRule {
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

extension Medusa.AdminCreateShippingOptionRule {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([String])
        case other(JSON)
    }
}
