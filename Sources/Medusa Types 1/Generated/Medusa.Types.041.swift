public import JSON
public import JSON_Macros

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminBatchUpdateInventoryItemLocationLevels: Hashable, Sendable, JSON.Coded {
        public var locationId: String
        public var stockedQuantity: Double?
        public var incomingQuantity: Double?
        public var id: String?

        public init(locationId: String, stockedQuantity: Double? = nil, incomingQuantity: Double? = nil, id: String? = nil) {
            self.locationId = locationId
            self.stockedQuantity = stockedQuantity
            self.incomingQuantity = incomingQuantity
            self.id = id
        }
    }
}
