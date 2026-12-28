public import Medusa_Contracts_5
public import Medusa_Types
public import Medusa_Types_1

extension Medusa.Path.Admin {
    public struct ShippingOption: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Admin {
    public func shippingOption(_ id: String) -> Medusa.Path.Admin.ShippingOption { .init(contract: contract, id: id) }
}

extension Medusa.Path.Admin.ShippingOption {
    public func get(fields: String? = nil) async throws(Medusa.Failure) -> Medusa.AdminShippingOptionResponse {
        try await self.contract.admin.shippingOptions.get(id: self.id, MedusaContracts5.Admin.ShippingOptions.Request.GetQuery(fields: fields))
    }

    public func update(
        _ query: MedusaContracts5.Admin.ShippingOptions.Request.UpdateQuery,
        _ request: MedusaContracts5.Admin.ShippingOptions.Request.Update
    ) async throws(Medusa.Failure) -> Medusa.AdminShippingOptionResponse {
        try await self.contract.admin.shippingOptions.update(id: self.id, query, request)
    }

    public func delete() async throws(Medusa.Failure) -> Medusa.AdminShippingOptionDeleteResponse { try await self.contract.admin.shippingOptions.delete(id: self.id) }
}
