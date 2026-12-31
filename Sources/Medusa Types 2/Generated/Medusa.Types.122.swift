public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Medusa_Types_1

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BaseExchangeItem: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var exchangeId: String
        public var orderId: String
        public var itemId: String
        public var quantity: Double
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var metadata: JSON?
        public var item: Medusa.AdminOrderLineItem?

        @inline(never)
        public init(
            id: String,
            exchangeId: String,
            orderId: String,
            itemId: String,
            quantity: Double,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            metadata: JSON? = nil,
            item: Medusa.AdminOrderLineItem? = nil
        ) {
            self.id = id
            self.exchangeId = exchangeId
            self.orderId = orderId
            self.itemId = itemId
            self.quantity = quantity
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.metadata = metadata
            self.item = item
        }
    }
}
