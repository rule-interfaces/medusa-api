public import JSON
public import JSON_Macros

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminBatchCreateInventoryItemsLocationLevels: Hashable, Sendable, JSON.Coded {
        public var locationId: String
        public var inventoryItemId: String
        public var stockedQuantity: Double?
        public var incomingQuantity: Double?

        public init(locationId: String, inventoryItemId: String, stockedQuantity: Double? = nil, incomingQuantity: Double? = nil) {
            self.locationId = locationId
            self.inventoryItemId = inventoryItemId
            self.stockedQuantity = stockedQuantity
            self.incomingQuantity = incomingQuantity
        }
    }
}
