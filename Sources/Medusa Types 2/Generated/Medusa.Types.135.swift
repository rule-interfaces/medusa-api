public import JSON
public import JSON_Macros
public import Medusa_Types_1

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminProductVariantInventoryItemLink: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var variantId: String
        public var inventoryItemId: String
        public var variant: JSON?
        public var inventory: Medusa.AdminInventoryItem?
        public var requiredQuantity: Double?

        public init(id: String, variantId: String, inventoryItemId: String, variant: JSON? = nil, inventory: Medusa.AdminInventoryItem? = nil, requiredQuantity: Double? = nil) {
            self.id = id
            self.variantId = variantId
            self.inventoryItemId = inventoryItemId
            self.variant = variant
            self.inventory = inventory
            self.requiredQuantity = requiredQuantity
        }
    }
}
