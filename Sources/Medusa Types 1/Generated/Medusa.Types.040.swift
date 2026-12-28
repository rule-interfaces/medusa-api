public import JSON
public import JSON_Macros

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminBatchCreateInventoryItemLocationLevels: Hashable, Sendable, JSON.Coded {
        public var locationId: String
        public var stockedQuantity: Double?
        public var incomingQuantity: Double?

        public init(locationId: String, stockedQuantity: Double? = nil, incomingQuantity: Double? = nil) {
            self.locationId = locationId
            self.stockedQuantity = stockedQuantity
            self.incomingQuantity = incomingQuantity
        }
    }
}
