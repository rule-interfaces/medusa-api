public import Medusa_Contracts_4
public import Medusa_Types

extension Medusa.Path.Admin.Products {
    public struct Batch: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Admin.Products {
    public var batch: Medusa.Path.Admin.Products.Batch { .init(contract: contract) }
}

extension Medusa.Path.Admin.Products.Batch {
    public func create(
        _ query: MedusaContracts4.Admin.Products.Batch.Request.CreateQuery,
        _ request: MedusaContracts4.Admin.Products.Batch.Request.Create
    ) async throws(Medusa.Failure) -> Medusa.AdminBatchProductResponse {
        try await self.contract.admin.products.batch.create(query, request)
    }
}
