public import Medusa_Contracts_5
public import Medusa_Types
public import Medusa_Types_1

extension Medusa.Path.Admin {
    public struct SalesChannel: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Admin {
    public func salesChannel(_ id: String) -> Medusa.Path.Admin.SalesChannel { .init(contract: contract, id: id) }
}

extension Medusa.Path.Admin.SalesChannel {
    public func get(fields: String? = nil) async throws(Medusa.Failure) -> Medusa.AdminSalesChannelResponse {
        try await self.contract.admin.salesChannels.get(id: self.id, MedusaContracts5.Admin.SalesChannels.Request.GetQuery(fields: fields))
    }

    public func update(
        _ query: MedusaContracts5.Admin.SalesChannels.Request.UpdateQuery,
        _ request: MedusaContracts5.Admin.SalesChannels.Request.Update
    ) async throws(Medusa.Failure) -> Medusa.AdminSalesChannelResponse {
        try await self.contract.admin.salesChannels.update(id: self.id, query, request)
    }

    public func delete() async throws(Medusa.Failure) -> Medusa.AdminSalesChannelDeleteResponse { try await self.contract.admin.salesChannels.delete(id: self.id) }

    public func products(
        _ query: MedusaContracts5.Admin.SalesChannels.Request.ProductsQuery,
        _ request: MedusaContracts5.Admin.SalesChannels.Request.Products
    ) async throws(Medusa.Failure) -> Medusa.AdminSalesChannelResponse {
        try await self.contract.admin.salesChannels.products(id: self.id, query, request)
    }
}
