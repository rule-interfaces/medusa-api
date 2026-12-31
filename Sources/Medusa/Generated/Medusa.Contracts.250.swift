import Medusa_Contracts_3
public import Medusa_Types
public import Medusa_Types_1
public import Medusa_Types_2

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
        fields: String? = nil,
        create: [Medusa.AdminCreateProductVariant]? = nil,
        update: [Medusa.AdminBatchUpdateProductVariant]? = nil,
        delete: [String]? = nil
    ) async throws(Medusa.Failure) -> Medusa.AdminBatchProductVariantResponse {
        try await self.contract.admin.products.variants.batch.create(
            id: self.id,
            MedusaContracts3.Admin.Products.Variants.Batch.Request.CreateQuery(fields: fields),
            MedusaContracts3.Admin.Products.Variants.Batch.Request.Create(create: create, update: update, delete: delete)
        )
    }
}
