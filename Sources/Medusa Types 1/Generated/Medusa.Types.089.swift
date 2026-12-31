public import JSON
public import JSON_Macros

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminCreatePromotionRule: Hashable, Sendable, JSON.Coded {
        public var `operator`: Medusa.AdminCreatePromotionRule.Operator
        public var attribute: String
        public var values: Medusa.AdminCreatePromotionRule.Values
        public var description: String?

        public init(operator: Medusa.AdminCreatePromotionRule.Operator, attribute: String, values: Medusa.AdminCreatePromotionRule.Values, description: String? = nil) {
            self.`operator` = `operator`
            self.attribute = attribute
            self.values = values
            self.description = description
        }
    }
}

extension Medusa.AdminCreatePromotionRule.Operator {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "gte": .gte
            case "lte": .lte
            case "gt": .gt
            case "lt": .lt
            case "eq": .eq
            case "ne": .ne
            case "in": .`in`
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .gte: "gte"
        case .lte: "lte"
        case .gt: "gt"
        case .lt: "lt"
        case .eq: "eq"
        case .ne: "ne"
        case .`in`: "in"
        case .other(let value): value
        }
    }
}

extension Medusa.AdminCreatePromotionRule.Values {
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

extension Medusa.AdminCreatePromotionRule {
    public enum Operator: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case gte
        case lte
        case gt
        case lt
        case eq
        case ne
        case `in`
        case other(String)
    }
}

extension Medusa.AdminCreatePromotionRule {
    public enum Values: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([String])
        case other(JSON)
    }
}
