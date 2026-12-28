public import Medusa_Contracts_1
public import Medusa_Types
public import Medusa_Types_1

extension Medusa.Path.Admin {
    public struct ApiKeys: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Admin {
    public var apiKeys: Medusa.Path.Admin.ApiKeys { .init(contract: contract) }
}

extension Medusa.Path.Admin.ApiKeys {
    public func list(
        fields: String? = nil,
        offset: Double? = nil,
        limit: Double? = nil,
        order: String? = nil,
        q: String? = nil,
        id: MedusaContracts1.Admin.ApiKeys.Request.ListQuery.Id? = nil,
        title: MedusaContracts1.Admin.ApiKeys.Request.ListQuery.Title? = nil,
        token: MedusaContracts1.Admin.ApiKeys.Request.ListQuery.Token? = nil,
        type: MedusaContracts1.Admin.ApiKeys.Request.ListQuery.TypeValue? = nil,
        createdAt: MedusaContracts1.Admin.ApiKeys.Request.ListQuery.CreatedAt? = nil,
        updatedAt: MedusaContracts1.Admin.ApiKeys.Request.ListQuery.UpdatedAt? = nil,
        deletedAt: MedusaContracts1.Admin.ApiKeys.Request.ListQuery.DeletedAt? = nil,
        revokedAt: MedusaContracts1.Admin.ApiKeys.Request.ListQuery.RevokedAt? = nil,
        and: [[String: String]]? = nil,
        or: [[String: String]]? = nil,
        withDeleted: Bool? = nil
    ) async throws(Medusa.Failure) -> MedusaContracts1.Admin.ApiKeys.Reply.List {
        try await self.contract.admin.apiKeys.list(
            MedusaContracts1.Admin.ApiKeys.Request.ListQuery(
                fields: fields,
                offset: offset,
                limit: limit,
                order: order,
                q: q,
                id: id,
                title: title,
                token: token,
                type: type,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                revokedAt: revokedAt,
                and: and,
                or: or,
                withDeleted: withDeleted
            )
        )
    }

    public func create(title: String, type: MedusaContracts1.Admin.ApiKeys.Request.Create.TypeValue) async throws(Medusa.Failure) -> Medusa.AdminApiKeyResponse {
        try await self.contract.admin.apiKeys.create(MedusaContracts1.Admin.ApiKeys.Request.Create(title: title, type: type))
    }
}
