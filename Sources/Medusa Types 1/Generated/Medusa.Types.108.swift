public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminShippingOptionRule: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var attribute: String
        public var `operator`: Medusa.AdminShippingOptionRule.Operator
        public var value: Medusa.AdminShippingOptionRule.Value
        public var shippingOptionId: String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var deletedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(
            id: String,
            attribute: String,
            operator: Medusa.AdminShippingOptionRule.Operator,
            value: Medusa.AdminShippingOptionRule.Value,
            shippingOptionId: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            deletedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        ) {
            self.id = id
            self.attribute = attribute
            self.`operator` = `operator`
            self.value = value
            self.shippingOptionId = shippingOptionId
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.deletedAt = deletedAt
        }
    }
}

extension Medusa.AdminShippingOptionRule.Operator {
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

extension Medusa.AdminShippingOptionRule.Value {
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

extension Medusa.AdminShippingOptionRule {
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

extension Medusa.AdminShippingOptionRule {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([String])
        case other(JSON)
    }
}
