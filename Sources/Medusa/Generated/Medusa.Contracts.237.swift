public import Medusa_Contracts_3
public import Medusa_Types_1

extension Medusa.Path.Admin.PriceList.Prices {
    public struct Batch: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Admin.PriceList.Prices {
    public var batch: Medusa.Path.Admin.PriceList.Prices.Batch { .init(contract: contract, id: id) }
}

extension Medusa.Path.Admin.PriceList.Prices.Batch {
    public func create(
        fields: String? = nil,
        create: [MedusaContracts3.Admin.PriceLists.Prices.Batch.Request.Create.CreateValue]? = nil,
        update: [MedusaContracts3.Admin.PriceLists.Prices.Batch.Request.Create.Update]? = nil,
        delete: [String]? = nil
    ) async throws(Medusa.Failure) -> Medusa.AdminPriceListBatchResponse {
        try await self.contract.admin.priceLists.prices.batch.create(
            id: self.id,
            MedusaContracts3.Admin.PriceLists.Prices.Batch.Request.CreateQuery(fields: fields),
            MedusaContracts3.Admin.PriceLists.Prices.Batch.Request.Create(create: create, update: update, delete: delete)
        )
    }
}
