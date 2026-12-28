public import JSON
public import JSON_Macros

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InventoryLevel: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var inventoryItemId: String
        public var locationId: String
        public var stockedQuantity: Double
        public var reservedQuantity: Double
        public var availableQuantity: Double
        public var incomingQuantity: Double
        public var metadata: JSON?

        public init(
            id: String,
            inventoryItemId: String,
            locationId: String,
            stockedQuantity: Double,
            reservedQuantity: Double,
            availableQuantity: Double,
            incomingQuantity: Double,
            metadata: JSON? = nil
        ) {
            self.id = id
            self.inventoryItemId = inventoryItemId
            self.locationId = locationId
            self.stockedQuantity = stockedQuantity
            self.reservedQuantity = reservedQuantity
            self.availableQuantity = availableQuantity
            self.incomingQuantity = incomingQuantity
            self.metadata = metadata
        }
    }
}
