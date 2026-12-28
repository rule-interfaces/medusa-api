import Medusa_Contracts_3
public import Medusa_Types
public import Medusa_Types_1

extension Medusa.Path.Admin.PriceList {
    public struct Prices: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Admin.PriceList {
    public var prices: Medusa.Path.Admin.PriceList.Prices { .init(contract: contract, id: id) }
}

extension Medusa.Path.Admin.PriceList.Prices {
    public func list(fields: String? = nil) async throws(Medusa.Failure) -> Medusa.AdminPriceListPriceListResponse {
        try await self.contract.admin.priceLists.prices.list(id: self.id, MedusaContracts3.Admin.PriceLists.Prices.Request.ListQuery(fields: fields))
    }
}
