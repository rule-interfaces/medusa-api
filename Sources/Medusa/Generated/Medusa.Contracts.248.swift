public import JSON
public import Medusa_Contracts_3
public import Medusa_Types_1
public import Medusa_Types_2

extension Medusa.Path.Admin.Product.Options {
    public struct Batch: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Admin.Product.Options {
    public var batch: Medusa.Path.Admin.Product.Options.Batch { .init(contract: contract, id: id) }
}

extension Medusa.Path.Admin.Product.Options.Batch {
    public func create(
        add: [MedusaContracts3.Admin.Products.Options.Batch.Request.Create.Add]? = nil,
        remove: [String]? = nil,
        update: [Medusa.AdminUpdateProductOptionValues]? = nil,
        ranks: JSON? = nil
    ) async throws(Medusa.Failure) -> Medusa.AdminProductResponse {
        try await self.contract.admin.products.options.batch.create(id: self.id, MedusaContracts3.Admin.Products.Options.Batch.Request.Create(add: add, remove: remove, update: update, ranks: ranks))
    }
}
