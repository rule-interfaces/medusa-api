public import Medusa_Contracts_4
public import Medusa_Types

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
    public func update(
        _ query: MedusaContracts4.Admin.Products.Variants.InventoryItems.Request.UpdateQuery,
        _ request: MedusaContracts4.Admin.Products.Variants.InventoryItems.Request.Update
    ) async throws(Medusa.Failure) -> Medusa.AdminProductVariantResponse {
        try await self.contract.admin.products.variants.inventoryItems.update(id: self.id, variantId: self.variantId, inventoryItemId: self.inventoryItemId, query, request)
    }

    public func delete(fields: String? = nil) async throws(Medusa.Failure) -> Medusa.AdminProductVariantInventoryLinkDeleteResponse {
        try await self.contract.admin.products.variants.inventoryItems.delete(
            id: self.id,
            variantId: self.variantId,
            inventoryItemId: self.inventoryItemId,
            MedusaContracts4.Admin.Products.Variants.InventoryItems.Request.DeleteQuery(fields: fields)
        )
    }
}
