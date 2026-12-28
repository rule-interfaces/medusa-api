public import JSON
public import JSON_Macros

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PriceRule: Hashable, Sendable, JSON.Coded {
        public var attribute: String
        public var `operator`: Medusa.PriceRule.Operator
        public var value: Double

        public init(attribute: String, operator: Medusa.PriceRule.Operator, value: Double) {
            self.attribute = attribute
            self.`operator` = `operator`
            self.value = value
        }
    }
}

extension Medusa.PriceRule.Operator {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "gt": .gt
            case "lt": .lt
            case "eq": .eq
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
        case .lte: "lte"
        case .gte: "gte"
        case .other(let value): value
        }
    }
}

extension Medusa.PriceRule {
    public enum Operator: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case gt
        case lt
        case eq
        case lte
        case gte
        case other(String)
    }
}
