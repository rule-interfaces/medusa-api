public import Medusa_Contracts_3
public import Medusa_Types
public import Medusa_Types_1

extension Medusa.Path.Admin {
    public struct PriceList: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Admin {
    public func priceList(_ id: String) -> Medusa.Path.Admin.PriceList { .init(contract: contract, id: id) }
}

extension Medusa.Path.Admin.PriceList {
    public func get(fields: String? = nil) async throws(Medusa.Failure) -> Medusa.AdminPriceListResponse {
        try await self.contract.admin.priceLists.get(id: self.id, MedusaContracts3.Admin.PriceLists.Request.GetQuery(fields: fields))
    }

    public func update(
        _ query: MedusaContracts3.Admin.PriceLists.Request.UpdateQuery,
        _ request: MedusaContracts3.Admin.PriceLists.Request.Update
    ) async throws(Medusa.Failure) -> Medusa.AdminPriceListResponse {
        try await self.contract.admin.priceLists.update(id: self.id, query, request)
    }

    public func delete() async throws(Medusa.Failure) -> Medusa.AdminPriceListDeleteResponse { try await self.contract.admin.priceLists.delete(id: self.id) }

    public func products(
        _ query: MedusaContracts3.Admin.PriceLists.Request.ProductsQuery,
        _ request: MedusaContracts3.Admin.PriceLists.Request.Products
    ) async throws(Medusa.Failure) -> Medusa.AdminPriceListResponse {
        try await self.contract.admin.priceLists.products(id: self.id, query, request)
    }
}
