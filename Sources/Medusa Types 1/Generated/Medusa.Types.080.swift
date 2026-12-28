public import JSON
public import JSON_Macros

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminBatchDeleteVariantInventoryItem: Hashable, Sendable, JSON.Coded {
        public var inventoryItemId: String
        public var variantId: String

        public init(inventoryItemId: String, variantId: String) {
            self.inventoryItemId = inventoryItemId
            self.variantId = variantId
        }
    }
}
