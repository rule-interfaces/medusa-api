public import Coder
public import Email
public import JSON
public import Medusa_Contracts_2
public import Medusa_Types_2

extension Medusa.Path.Admin {
    public struct Invites: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Admin {
    public var invites: Medusa.Path.Admin.Invites { .init(contract: contract) }
}

extension Medusa.Path.Admin.Invites {
    public func list(
        fields: String? = nil,
        offset: Double? = nil,
        limit: Double? = nil,
        order: String? = nil,
        q: String? = nil,
        id: MedusaContracts2.Admin.Invites.Request.ListQuery.Id? = nil,
        email: MedusaContracts2.Admin.Invites.Request.ListQuery.Email? = nil,
        createdAt: MedusaContracts2.Admin.Invites.Request.ListQuery.CreatedAt? = nil,
        updatedAt: MedusaContracts2.Admin.Invites.Request.ListQuery.UpdatedAt? = nil,
        deletedAt: MedusaContracts2.Admin.Invites.Request.ListQuery.DeletedAt? = nil,
        and: [[String: String]]? = nil,
        or: [[String: String]]? = nil,
        withDeleted: Bool? = nil
    ) async throws(Medusa.Failure) -> MedusaContracts2.Admin.Invites.Reply.List {
        try await self.contract.admin.invites.list(
            MedusaContracts2.Admin.Invites.Request.ListQuery(
                fields: fields,
                offset: offset,
                limit: limit,
                order: order,
                q: q,
                id: id,
                email: email,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                and: and,
                or: or,
                withDeleted: withDeleted
            )
        )
    }

    public func create(
        email: Coder::Coder.Text<Email::Email.Address>,
        fields: String? = nil,
        metadata: JSON? = nil,
        roles: [MedusaContracts2.Admin.Invites.Request.Create.Roles]? = nil
    ) async throws(Medusa.Failure) -> Medusa.AdminInviteResponse {
        try await self.contract.admin.invites.create(
            MedusaContracts2.Admin.Invites.Request.CreateQuery(fields: fields),
            MedusaContracts2.Admin.Invites.Request.Create(email: email, metadata: metadata, roles: roles)
        )
    }
}
