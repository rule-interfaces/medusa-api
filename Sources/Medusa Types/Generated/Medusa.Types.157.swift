public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Medusa_Types_1

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BaseClaimItem: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var claimId: String
        public var orderId: String
        public var itemId: String
        public var quantity: Double
        public var reason: Medusa.BaseClaimItem.Reason
        public var rawQuantity: Medusa.BaseClaimItem.RawQuantity
        public var metadata: JSON?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var item: Medusa.AdminOrderLineItem?

        @inline(never)
        public init(
            id: String,
            claimId: String,
            orderId: String,
            itemId: String,
            quantity: Double,
            reason: Medusa.BaseClaimItem.Reason,
            rawQuantity: Medusa.BaseClaimItem.RawQuantity,
            metadata: JSON? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            item: Medusa.AdminOrderLineItem? = nil
        ) {
            self.id = id
            self.claimId = claimId
            self.orderId = orderId
            self.itemId = itemId
            self.quantity = quantity
            self.reason = reason
            self.rawQuantity = rawQuantity
            self.metadata = metadata
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.item = item
        }
    }
}

extension Medusa.BaseClaimItem.Reason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "missing_item": .missingItem
            case "wrong_item": .wrongItem
            case "production_failure": .productionFailure
            case "other": .other
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .missingItem: "missing_item"
        case .wrongItem: "wrong_item"
        case .productionFailure: "production_failure"
        case .other: "other"
        case .otherValue(let value): value
        }
    }
}

extension Medusa.BaseClaimItem.RawQuantity.Value {
    public static var coder: Medusa.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Medusa.BaseClaimItem.RawQuantity {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        case other(JSON)
    }
}

extension Medusa.BaseClaimItem {
    public enum Reason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case missingItem
        case wrongItem
        case productionFailure
        case other
        case otherValue(String)
    }
}

extension Medusa.BaseClaimItem {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RawQuantity: Hashable, Sendable, JSON.Coded {
        public var value: Medusa.BaseClaimItem.RawQuantity.Value

        public init(value: Medusa.BaseClaimItem.RawQuantity.Value) {
            self.value = value
        }
    }
}
