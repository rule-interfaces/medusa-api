public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrderCreditLine: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var orderId: String
        public var order: JSON
        public var reference: String
        public var referenceId: String
        public var metadata: JSON
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var amount: Double

        public init(
            id: String,
            orderId: String,
            order: JSON,
            reference: String,
            referenceId: String,
            metadata: JSON,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            amount: Double
        ) {
            self.id = id
            self.orderId = orderId
            self.order = order
            self.reference = reference
            self.referenceId = referenceId
            self.metadata = metadata
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.amount = amount
        }
    }
}
