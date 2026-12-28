public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrderLineItemAdjustment: Hashable, Sendable, JSON.Coded {
        public var item: JSON
        public var itemId: String
        public var id: String
        public var amount: Double
        public var orderId: String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var version: Double
        public var code: String?
        public var description: String?
        public var promotionId: String?
        public var providerId: String?

        public init(
            item: JSON,
            itemId: String,
            id: String,
            amount: Double,
            orderId: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            version: Double,
            code: String? = nil,
            description: String? = nil,
            promotionId: String? = nil,
            providerId: String? = nil
        ) {
            self.item = item
            self.itemId = itemId
            self.id = id
            self.amount = amount
            self.orderId = orderId
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.version = version
            self.code = code
            self.description = description
            self.promotionId = promotionId
            self.providerId = providerId
        }
    }
}
