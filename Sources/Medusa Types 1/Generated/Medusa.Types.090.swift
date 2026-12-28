public import JSON
public import JSON_Macros

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminPromotionRule: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var values: [Medusa.BasePromotionRuleValue]
        public var description: String?
        public var attribute: String?
        public var `operator`: Medusa.AdminPromotionRule.Operator?

        public init(id: String, values: [Medusa.BasePromotionRuleValue], description: String? = nil, attribute: String? = nil, operator: Medusa.AdminPromotionRule.Operator? = nil) {
            self.id = id
            self.values = values
            self.description = description
            self.attribute = attribute
            self.`operator` = `operator`
        }
    }
}

extension Medusa.AdminPromotionRule.Operator {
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
        case .other(let value): value
        }
    }
}

extension Medusa.AdminPromotionRule {
    public enum Operator: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case gt
        case lt
        case eq
        case ne
        case `in`
        case lte
        case gte
        case other(String)
    }
}
