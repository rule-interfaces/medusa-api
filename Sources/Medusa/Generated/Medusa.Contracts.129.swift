public import JSON
public import Medusa_Contracts_5
public import Medusa_Types_2

extension Medusa.Path.Admin {
    public struct ShippingProfiles: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Admin {
    public var shippingProfiles: Medusa.Path.Admin.ShippingProfiles { .init(contract: contract) }
}

extension Medusa.Path.Admin.ShippingProfiles {
    public func list(
        fields: String? = nil,
        offset: Double? = nil,
        limit: Double? = nil,
        order: String? = nil,
        id: MedusaContracts5.Admin.ShippingProfiles.Request.ListQuery.Id? = nil,
        q: String? = nil,
        type: String? = nil,
        name: String? = nil,
        createdAt: MedusaContracts5.Admin.ShippingProfiles.Request.ListQuery.CreatedAt? = nil,
        updatedAt: MedusaContracts5.Admin.ShippingProfiles.Request.ListQuery.UpdatedAt? = nil,
        deletedAt: MedusaContracts5.Admin.ShippingProfiles.Request.ListQuery.DeletedAt? = nil,
        and: [[String: String]]? = nil,
        or: [[String: String]]? = nil,
        withDeleted: Bool? = nil
    ) async throws(Medusa.Failure) -> MedusaContracts5.Admin.ShippingProfiles.Reply.List {
        try await self.contract.admin.shippingProfiles.list(
            MedusaContracts5.Admin.ShippingProfiles.Request.ListQuery(
                fields: fields,
                offset: offset,
                limit: limit,
                order: order,
                id: id,
                q: q,
                type: type,
                name: name,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                and: and,
                or: or,
                withDeleted: withDeleted
            )
        )
    }

    public func create(name: String, type: String, fields: String? = nil, metadata: JSON? = nil) async throws(Medusa.Failure) -> Medusa.AdminShippingProfileResponse {
        try await self.contract.admin.shippingProfiles.create(
            MedusaContracts5.Admin.ShippingProfiles.Request.CreateQuery(fields: fields),
            MedusaContracts5.Admin.ShippingProfiles.Request.Create(name: name, type: type, metadata: metadata)
        )
    }
}
