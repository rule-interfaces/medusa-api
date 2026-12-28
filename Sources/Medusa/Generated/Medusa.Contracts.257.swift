public import Medusa_Contracts_4
public import Medusa_Types

extension Medusa.Path.Admin.Product {
    public struct Variant: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
        package let variantId: String
    }
}

extension Medusa.Path.Admin.Product {
    public func variant(_ variantId: String) -> Medusa.Path.Admin.Product.Variant { .init(contract: contract, id: id, variantId: variantId) }
}

extension Medusa.Path.Admin.Product.Variant {
    public func get(fields: String? = nil) async throws(Medusa.Failure) -> Medusa.AdminProductVariantResponse {
        try await self.contract.admin.products.variants.get(id: self.id, variantId: self.variantId, MedusaContracts4.Admin.Products.Variants.Request.GetQuery(fields: fields))
    }

    public func update(
        _ query: MedusaContracts4.Admin.Products.Variants.Request.UpdateQuery,
        _ request: MedusaContracts4.Admin.Products.Variants.Request.Update
    ) async throws(Medusa.Failure) -> Medusa.AdminProductResponse {
        try await self.contract.admin.products.variants.update(id: self.id, variantId: self.variantId, query, request)
    }

    public func delete(fields: String? = nil) async throws(Medusa.Failure) -> Medusa.AdminProductVariantDeleteResponse {
        try await self.contract.admin.products.variants.delete(id: self.id, variantId: self.variantId, MedusaContracts4.Admin.Products.Variants.Request.DeleteQuery(fields: fields))
    }
}
