import Medusa_Contracts_4
public import Medusa_Types
public import Medusa_Types_1
public import Medusa_Types_2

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
        try await self.contract.admin.shippingOptionTypes.get(id: self.id, MedusaContracts4.Admin.ShippingOptionTypes.Request.GetQuery(fields: fields))
    }

    public func update(fields: String? = nil, code: String? = nil, description: String? = nil, label: String? = nil) async throws(Medusa.Failure) -> Medusa.AdminShippingOptionTypeResponse {
        try await self.contract.admin.shippingOptionTypes.update(
            id: self.id,
            MedusaContracts4.Admin.ShippingOptionTypes.Request.UpdateQuery(fields: fields),
            MedusaContracts4.Admin.ShippingOptionTypes.Request.Update(code: code, description: description, label: label)
        )
    }

    public func delete() async throws(Medusa.Failure) -> Medusa.AdminShippingOptionTypeDeleteResponse { try await self.contract.admin.shippingOptionTypes.delete(id: self.id) }
}
