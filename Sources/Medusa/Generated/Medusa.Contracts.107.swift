import Medusa_Contracts_3
public import Medusa_Types
public import Medusa_Types_2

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
        fields: String? = nil,
        create: [Medusa.AdminCreateProduct]? = nil,
        update: [Medusa.AdminBatchUpdateProduct]? = nil,
        delete: [String]? = nil
    ) async throws(Medusa.Failure) -> Medusa.AdminBatchProductResponse {
        try await self.contract.admin.products.batch.create(
            MedusaContracts3.Admin.Products.Batch.Request.CreateQuery(fields: fields),
            MedusaContracts3.Admin.Products.Batch.Request.Create(create: create, update: update, delete: delete)
        )
    }
}
