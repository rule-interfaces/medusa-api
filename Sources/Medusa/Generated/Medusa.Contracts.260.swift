import Medusa_Contracts_3
public import Medusa_Types
public import Medusa_Types_2

extension Medusa.Path.Admin.Product.Variant {
    public struct InventoryItem: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
        package let variantId: String
        package let inventoryItemId: String
    }
}

extension Medusa.Path.Admin.Product.Variant {
    public func inventoryItem(_ inventoryItemId: String) -> Medusa.Path.Admin.Product.Variant.InventoryItem {
        .init(contract: contract, id: id, variantId: variantId, inventoryItemId: inventoryItemId)
    }
}

extension Medusa.Path.Admin.Product.Variant.InventoryItem {
    public func update(requiredQuantity: Double, fields: String? = nil) async throws(Medusa.Failure) -> Medusa.AdminProductVariantResponse {
        try await self.contract.admin.products.variants.inventoryItems.update(
            id: self.id,
            variantId: self.variantId,
            inventoryItemId: self.inventoryItemId,
            MedusaContracts3.Admin.Products.Variants.InventoryItems.Request.UpdateQuery(fields: fields),
            MedusaContracts3.Admin.Products.Variants.InventoryItems.Request.Update(requiredQuantity: requiredQuantity)
        )
    }

    public func delete(fields: String? = nil) async throws(Medusa.Failure) -> Medusa.AdminProductVariantInventoryLinkDeleteResponse {
        try await self.contract.admin.products.variants.inventoryItems.delete(
            id: self.id,
            variantId: self.variantId,
            inventoryItemId: self.inventoryItemId,
            MedusaContracts3.Admin.Products.Variants.InventoryItems.Request.DeleteQuery(fields: fields)
        )
    }
}
