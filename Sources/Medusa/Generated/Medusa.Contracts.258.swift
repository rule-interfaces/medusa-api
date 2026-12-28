public import Medusa_Contracts_4
public import Medusa_Types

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
    public func create(
        _ query: MedusaContracts4.Admin.Products.Variants.InventoryItems.Request.CreateQuery,
        _ request: MedusaContracts4.Admin.Products.Variants.InventoryItems.Request.Create
    ) async throws(Medusa.Failure) -> Medusa.AdminProductVariantResponse {
        try await self.contract.admin.products.variants.inventoryItems.create(id: self.id, variantId: self.variantId, query, request)
    }
}
