public import Medusa_Types

extension Medusa.Path.Admin.Product.Variants {
    public struct InventoryItems: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Admin.Product.Variants {
    public var inventoryItems: Medusa.Path.Admin.Product.Variants.InventoryItems { .init(contract: contract, id: id) }
}
