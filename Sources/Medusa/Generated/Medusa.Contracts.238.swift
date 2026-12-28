public import Medusa_Contracts_3
public import Medusa_Types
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
        _ query: MedusaContracts3.Admin.PriceLists.Prices.Batch.Request.CreateQuery,
        _ request: MedusaContracts3.Admin.PriceLists.Prices.Batch.Request.Create
    ) async throws(Medusa.Failure) -> Medusa.AdminPriceListBatchResponse {
        try await self.contract.admin.priceLists.prices.batch.create(id: self.id, query, request)
    }
}
