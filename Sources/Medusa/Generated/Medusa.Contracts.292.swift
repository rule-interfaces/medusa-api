public import JSON
import Medusa_Contracts_5
public import Medusa_Types
public import Medusa_Types_1
public import Medusa_Types_2

extension Medusa.Path.Admin {
    public struct ShippingProfile: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Admin {
    public func shippingProfile(_ id: String) -> Medusa.Path.Admin.ShippingProfile { .init(contract: contract, id: id) }
}

extension Medusa.Path.Admin.ShippingProfile {
    public func get(fields: String? = nil) async throws(Medusa.Failure) -> Medusa.AdminShippingProfileResponse {
        try await self.contract.admin.shippingProfiles.get(id: self.id, MedusaContracts5.Admin.ShippingProfiles.Request.GetQuery(fields: fields))
    }

    public func update(fields: String? = nil, name: String? = nil, type: String? = nil, metadata: JSON? = nil) async throws(Medusa.Failure) -> Medusa.AdminShippingProfileResponse {
        try await self.contract.admin.shippingProfiles.update(
            id: self.id,
            MedusaContracts5.Admin.ShippingProfiles.Request.UpdateQuery(fields: fields),
            MedusaContracts5.Admin.ShippingProfiles.Request.Update(name: name, type: type, metadata: metadata)
        )
    }

    public func delete() async throws(Medusa.Failure) -> Medusa.AdminShippingProfileDeleteResponse { try await self.contract.admin.shippingProfiles.delete(id: self.id) }
}
