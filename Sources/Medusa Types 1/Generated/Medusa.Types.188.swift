import Coder_Macros
public import JSON
public import JSON_Macros

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminProductVariantInventoryLink: Hashable, Sendable, JSON.Coded {
        @Named("Product")
        public var product: Medusa.AdminProductVariantInventoryLink.Product
        @Named("Inventory")
        public var inventory: Medusa.AdminProductVariantInventoryLink.Inventory

        public init(product: Medusa.AdminProductVariantInventoryLink.Product, inventory: Medusa.AdminProductVariantInventoryLink.Inventory) {
            self.product = product
            self.inventory = inventory
        }
    }
}

extension Medusa.AdminProductVariantInventoryLink {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Product: Hashable, Sendable, JSON.Coded {
        public var variantId: String

        public init(variantId: String) {
            self.variantId = variantId
        }
    }
}

extension Medusa.AdminProductVariantInventoryLink {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Inventory: Hashable, Sendable, JSON.Coded {
        public var inventoryItemId: String

        public init(inventoryItemId: String) {
            self.inventoryItemId = inventoryItemId
        }
    }
}
