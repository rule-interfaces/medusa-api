public import Medusa_Contracts_5
public import Medusa_Types_2

extension Medusa.Path.Admin {
    public struct Stores: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Admin {
    public var stores: Medusa.Path.Admin.Stores { .init(contract: contract) }
}

extension Medusa.Path.Admin.Stores {
    public func list(
        fields: String? = nil,
        offset: Double? = nil,
        limit: Double? = nil,
        order: String? = nil,
        q: String? = nil,
        id: MedusaContracts5.Admin.Stores.Request.ListQuery.Id? = nil,
        name: MedusaContracts5.Admin.Stores.Request.ListQuery.Name? = nil,
        and: [[String: String]]? = nil,
        or: [[String: String]]? = nil,
        withDeleted: Bool? = nil
    ) async throws(Medusa.Failure) -> Medusa.AdminStoreListResponse {
        try await self.contract.admin.stores.list(
            MedusaContracts5.Admin.Stores.Request.ListQuery(fields: fields, offset: offset, limit: limit, order: order, q: q, id: id, name: name, and: and, or: or, withDeleted: withDeleted)
        )
    }
}
