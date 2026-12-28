public import Medusa_Contracts_5
public import Medusa_Types
public import Medusa_Types_1

extension Medusa.Path.Admin {
    public struct ShippingOptionType: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Admin {
    public func shippingOptionType(_ id: String) -> Medusa.Path.Admin.ShippingOptionType { .init(contract: contract, id: id) }
}

extension Medusa.Path.Admin.ShippingOptionType {
    public func get(fields: String? = nil) async throws(Medusa.Failure) -> Medusa.AdminShippingOptionTypeResponse {
        try await self.contract.admin.shippingOptionTypes.get(id: self.id, MedusaContracts5.Admin.ShippingOptionTypes.Request.GetQuery(fields: fields))
    }

    public func update(
        _ query: MedusaContracts5.Admin.ShippingOptionTypes.Request.UpdateQuery,
        _ request: MedusaContracts5.Admin.ShippingOptionTypes.Request.Update
    ) async throws(Medusa.Failure) -> Medusa.AdminShippingOptionTypeResponse {
        try await self.contract.admin.shippingOptionTypes.update(id: self.id, query, request)
    }

    public func delete() async throws(Medusa.Failure) -> Medusa.AdminShippingOptionTypeDeleteResponse { try await self.contract.admin.shippingOptionTypes.delete(id: self.id) }
}
