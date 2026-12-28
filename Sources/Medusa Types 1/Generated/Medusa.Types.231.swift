public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminFulfillmentItem: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var title: String
        public var quantity: Double
        public var sku: String
        public var barcode: String
        public var lineItemId: String
        public var inventoryItemId: String
        public var fulfillmentId: String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var deletedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(
            id: String,
            title: String,
            quantity: Double,
            sku: String,
            barcode: String,
            lineItemId: String,
            inventoryItemId: String,
            fulfillmentId: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            deletedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        ) {
            self.id = id
            self.title = title
            self.quantity = quantity
            self.sku = sku
            self.barcode = barcode
            self.lineItemId = lineItemId
            self.inventoryItemId = inventoryItemId
            self.fulfillmentId = fulfillmentId
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.deletedAt = deletedAt
        }
    }
}
