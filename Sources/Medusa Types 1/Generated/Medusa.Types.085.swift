public import JSON
public import JSON_Macros

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminCreateProductVariantInventoryKit: Hashable, Sendable, JSON.Coded {
        public var inventoryItemId: String
        public var requiredQuantity: Double

        public init(inventoryItemId: String, requiredQuantity: Double) {
            self.inventoryItemId = inventoryItemId
            self.requiredQuantity = requiredQuantity
        }
    }
}
