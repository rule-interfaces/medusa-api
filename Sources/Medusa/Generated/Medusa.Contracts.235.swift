public import JSON
public import Medusa_Contracts_3
public import Medusa_Types_1
public import Medusa_Types_2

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
        fields: String? = nil,
        title: String? = nil,
        description: String? = nil,
        startsAt: String? = nil,
        endsAt: String? = nil,
        status: MedusaContracts3.Admin.PriceLists.Request.Update.Status? = nil,
        type: MedusaContracts3.Admin.PriceLists.Request.Update.TypeValue? = nil,
        rules: JSON? = nil,
        metadata: JSON? = nil
    ) async throws(Medusa.Failure) -> Medusa.AdminPriceListResponse {
        try await self.contract.admin.priceLists.update(
            id: self.id,
            MedusaContracts3.Admin.PriceLists.Request.UpdateQuery(fields: fields),
            MedusaContracts3.Admin.PriceLists.Request.Update(title: title, description: description, startsAt: startsAt, endsAt: endsAt, status: status, type: type, rules: rules, metadata: metadata)
        )
    }

    public func delete() async throws(Medusa.Failure) -> Medusa.AdminPriceListDeleteResponse { try await self.contract.admin.priceLists.delete(id: self.id) }

    public func products(fields: String? = nil, remove: [String]? = nil) async throws(Medusa.Failure) -> Medusa.AdminPriceListResponse {
        try await self.contract.admin.priceLists.products(
            id: self.id,
            MedusaContracts3.Admin.PriceLists.Request.ProductsQuery(fields: fields),
            MedusaContracts3.Admin.PriceLists.Request.Products(remove: remove)
        )
    }
}
