public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminInventoryLevel: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var deletedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var inventoryItemId: String
        public var locationId: String
        public var stockedQuantity: Double
        public var reservedQuantity: Double
        public var incomingQuantity: Double
        public var metadata: JSON
        public var availableQuantity: Double
        public var inventoryItem: JSON?

        public init(
            id: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            deletedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            inventoryItemId: String,
            locationId: String,
            stockedQuantity: Double,
            reservedQuantity: Double,
            incomingQuantity: Double,
            metadata: JSON,
            availableQuantity: Double,
            inventoryItem: JSON? = nil
        ) {
            self.id = id
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.deletedAt = deletedAt
            self.inventoryItemId = inventoryItemId
            self.locationId = locationId
            self.stockedQuantity = stockedQuantity
            self.reservedQuantity = reservedQuantity
            self.incomingQuantity = incomingQuantity
            self.metadata = metadata
            self.availableQuantity = availableQuantity
            self.inventoryItem = inventoryItem
        }
    }
}
