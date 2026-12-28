public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BaseOrderItemDetail: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var itemId: String
        public var item: JSON
        public var quantity: Double
        public var fulfilledQuantity: Double
        public var deliveredQuantity: Double
        public var shippedQuantity: Double
        public var returnRequestedQuantity: Double
        public var returnReceivedQuantity: Double
        public var returnDismissedQuantity: Double
        public var writtenOffQuantity: Double
        public var metadata: JSON
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(
            id: String,
            itemId: String,
            item: JSON,
            quantity: Double,
            fulfilledQuantity: Double,
            deliveredQuantity: Double,
            shippedQuantity: Double,
            returnRequestedQuantity: Double,
            returnReceivedQuantity: Double,
            returnDismissedQuantity: Double,
            writtenOffQuantity: Double,
            metadata: JSON,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        ) {
            self.id = id
            self.itemId = itemId
            self.item = item
            self.quantity = quantity
            self.fulfilledQuantity = fulfilledQuantity
            self.deliveredQuantity = deliveredQuantity
            self.shippedQuantity = shippedQuantity
            self.returnRequestedQuantity = returnRequestedQuantity
            self.returnReceivedQuantity = returnReceivedQuantity
            self.returnDismissedQuantity = returnDismissedQuantity
            self.writtenOffQuantity = writtenOffQuantity
            self.metadata = metadata
            self.createdAt = createdAt
            self.updatedAt = updatedAt
        }
    }
}
