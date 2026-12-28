public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Medusa_Types_1

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminReservation: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var lineItemId: String
        public var locationId: String
        public var quantity: Double
        public var externalId: String
        public var description: String
        public var inventoryItemId: String
        public var inventoryItem: Medusa.AdminInventoryItem?
        public var metadata: JSON?
        public var createdBy: String?
        public var deletedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            id: String,
            lineItemId: String,
            locationId: String,
            quantity: Double,
            externalId: String,
            description: String,
            inventoryItemId: String,
            inventoryItem: Medusa.AdminInventoryItem? = nil,
            metadata: JSON? = nil,
            createdBy: String? = nil,
            deletedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.id = id
            self.lineItemId = lineItemId
            self.locationId = locationId
            self.quantity = quantity
            self.externalId = externalId
            self.description = description
            self.inventoryItemId = inventoryItemId
            self.inventoryItem = inventoryItem
            self.metadata = metadata
            self.createdBy = createdBy
            self.deletedAt = deletedAt
            self.createdAt = createdAt
            self.updatedAt = updatedAt
        }
    }
}
