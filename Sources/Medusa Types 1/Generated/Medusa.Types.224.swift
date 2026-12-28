public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrderTransaction: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var orderId: String
        public var amount: Double
        public var currencyCode: String
        public var reference: Medusa.OrderTransaction.Reference
        public var referenceId: String
        public var metadata: JSON
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var order: JSON
        public var version: Double

        public init(
            id: String,
            orderId: String,
            amount: Double,
            currencyCode: String,
            reference: Medusa.OrderTransaction.Reference,
            referenceId: String,
            metadata: JSON,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            order: JSON,
            version: Double
        ) {
            self.id = id
            self.orderId = orderId
            self.amount = amount
            self.currencyCode = currencyCode
            self.reference = reference
            self.referenceId = referenceId
            self.metadata = metadata
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.order = order
            self.version = version
        }
    }
}

extension Medusa.OrderTransaction.Reference {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "capture": .capture
            case "refund": .refund
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .capture: "capture"
        case .refund: "refund"
        case .other(let value): value
        }
    }
}

extension Medusa.OrderTransaction {
    public enum Reference: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case capture
        case refund
        case other(String)
    }
}
