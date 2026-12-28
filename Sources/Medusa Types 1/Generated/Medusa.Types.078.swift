public import JSON
public import JSON_Macros

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminBatchCreateVariantInventoryItem: Hashable, Sendable, JSON.Coded {
        public var requiredQuantity: Double
        public var inventoryItemId: String
        public var variantId: String

        public init(requiredQuantity: Double, inventoryItemId: String, variantId: String) {
            self.requiredQuantity = requiredQuantity
            self.inventoryItemId = inventoryItemId
            self.variantId = variantId
        }
    }
}
