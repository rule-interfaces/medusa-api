public import JSON
import Medusa_Contracts_4
public import Medusa_Types
public import Medusa_Types_1
public import Medusa_Types_2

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
        try await self.contract.admin.salesChannels.get(id: self.id, MedusaContracts4.Admin.SalesChannels.Request.GetQuery(fields: fields))
    }

    public func update(
        fields: String? = nil,
        name: String? = nil,
        description: String? = nil,
        isDisabled: Bool? = nil,
        metadata: JSON? = nil
    ) async throws(Medusa.Failure) -> Medusa.AdminSalesChannelResponse {
        try await self.contract.admin.salesChannels.update(
            id: self.id,
            MedusaContracts4.Admin.SalesChannels.Request.UpdateQuery(fields: fields),
            MedusaContracts4.Admin.SalesChannels.Request.Update(name: name, description: description, isDisabled: isDisabled, metadata: metadata)
        )
    }

    public func delete() async throws(Medusa.Failure) -> Medusa.AdminSalesChannelDeleteResponse { try await self.contract.admin.salesChannels.delete(id: self.id) }

    public func products(fields: String? = nil, add: [String]? = nil, remove: [String]? = nil) async throws(Medusa.Failure) -> Medusa.AdminSalesChannelResponse {
        try await self.contract.admin.salesChannels.products(
            id: self.id,
            MedusaContracts4.Admin.SalesChannels.Request.ProductsQuery(fields: fields),
            MedusaContracts4.Admin.SalesChannels.Request.Products(add: add, remove: remove)
        )
    }
}
