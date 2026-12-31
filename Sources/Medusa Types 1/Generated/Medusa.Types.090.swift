public import JSON
public import JSON_Macros

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminUpdatePromotionRule: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var values: Medusa.AdminUpdatePromotionRule.Values
        public var `operator`: Medusa.AdminUpdatePromotionRule.Operator?
        public var description: String?
        public var attribute: String?

        public init(id: String, values: Medusa.AdminUpdatePromotionRule.Values, operator: Medusa.AdminUpdatePromotionRule.Operator? = nil, description: String? = nil, attribute: String? = nil) {
            self.id = id
            self.values = values
            self.`operator` = `operator`
            self.description = description
            self.attribute = attribute
        }
    }
}

extension Medusa.AdminUpdatePromotionRule.Operator {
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

extension Medusa.AdminUpdatePromotionRule.Values {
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

extension Medusa.AdminUpdatePromotionRule {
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

extension Medusa.AdminUpdatePromotionRule {
    public enum Values: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([String])
        case other(JSON)
    }
}
