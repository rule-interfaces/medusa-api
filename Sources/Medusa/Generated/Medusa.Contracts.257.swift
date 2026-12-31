import Medusa_Contracts_3
public import Medusa_Types
public import Medusa_Types_2

extension Medusa.Path.Admin.Product.Variant {
    public struct InventoryItems: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
        package let variantId: String
    }
}

extension Medusa.Path.Admin.Product.Variant {
    public var inventoryItems: Medusa.Path.Admin.Product.Variant.InventoryItems { .init(contract: contract, id: id, variantId: variantId) }
}

extension Medusa.Path.Admin.Product.Variant.InventoryItems {
    public func create(requiredQuantity: Double, inventoryItemId: String, fields: String? = nil) async throws(Medusa.Failure) -> Medusa.AdminProductVariantResponse {
        try await self.contract.admin.products.variants.inventoryItems.create(
            id: self.id,
            variantId: self.variantId,
            MedusaContracts3.Admin.Products.Variants.InventoryItems.Request.CreateQuery(fields: fields),
            MedusaContracts3.Admin.Products.Variants.InventoryItems.Request.Create(requiredQuantity: requiredQuantity, inventoryItemId: inventoryItemId)
        )
    }
}
