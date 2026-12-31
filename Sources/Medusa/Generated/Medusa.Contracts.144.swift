public import Coder
public import Email
public import Medusa_Contracts_5
public import Medusa_Types_2

extension Medusa.Path.Admin {
    public struct Users: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Admin {
    public var users: Medusa.Path.Admin.Users { .init(contract: contract) }
}

extension Medusa.Path.Admin.Users {
    public func list(
        fields: String? = nil,
        offset: Double? = nil,
        limit: Double? = nil,
        order: String? = nil,
        q: String? = nil,
        id: MedusaContracts5.Admin.Users.Request.ListQuery.Id? = nil,
        email: Coder::Coder.Text<Email::Email.Address>? = nil,
        firstName: String? = nil,
        lastName: String? = nil,
        createdAt: MedusaContracts5.Admin.Users.Request.ListQuery.CreatedAt? = nil,
        updatedAt: MedusaContracts5.Admin.Users.Request.ListQuery.UpdatedAt? = nil,
        deletedAt: MedusaContracts5.Admin.Users.Request.ListQuery.DeletedAt? = nil,
        withDeleted: Bool? = nil
    ) async throws(Medusa.Failure) -> Medusa.AdminUserListResponse {
        try await self.contract.admin.users.list(
            MedusaContracts5.Admin.Users.Request.ListQuery(
                fields: fields,
                offset: offset,
                limit: limit,
                order: order,
                q: q,
                id: id,
                email: email,
                firstName: firstName,
                lastName: lastName,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                withDeleted: withDeleted
            )
        )
    }
}
