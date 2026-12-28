public import Medusa_Contracts_4
public import Medusa_Types

extension Medusa.Path.Admin.Product.Variants {
    public struct Batch: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Admin.Product.Variants {
    public var batch: Medusa.Path.Admin.Product.Variants.Batch { .init(contract: contract, id: id) }
}

extension Medusa.Path.Admin.Product.Variants.Batch {
    public func create(
        _ query: MedusaContracts4.Admin.Products.Variants.Batch.Request.CreateQuery,
        _ request: MedusaContracts4.Admin.Products.Variants.Batch.Request.Create
    ) async throws(Medusa.Failure) -> Medusa.AdminBatchProductVariantResponse {
        try await self.contract.admin.products.variants.batch.create(id: self.id, query, request)
    }
}
