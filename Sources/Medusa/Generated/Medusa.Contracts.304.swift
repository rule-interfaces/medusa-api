public import Medusa_Contracts_5
public import Medusa_Types_2

extension Medusa.Path.Admin.User {
    public struct Roles: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Admin.User {
    public var roles: Medusa.Path.Admin.User.Roles { .init(contract: contract, id: id) }
}

extension Medusa.Path.Admin.User.Roles {
    public func list(
        roleId: MedusaContracts5.Admin.Users.Roles.Request.ListQuery.RoleId? = nil,
        scope: MedusaContracts5.Admin.Users.Roles.Request.ListQuery.Scope? = nil,
        scopeId: MedusaContracts5.Admin.Users.Roles.Request.ListQuery.ScopeId? = nil,
        limit: Double? = nil,
        offset: Double? = nil,
        order: String? = nil,
        withDeleted: Bool? = nil,
        fields: String? = nil,
        and: [[String: String]]? = nil,
        or: [[String: String]]? = nil
    ) async throws(Medusa.Failure) -> Medusa.AdminUserRoleListResponse {
        try await self.contract.admin.users.roles.list(
            id: self.id,
            MedusaContracts5.Admin.Users.Roles.Request.ListQuery(
                roleId: roleId,
                scope: scope,
                scopeId: scopeId,
                limit: limit,
                offset: offset,
                order: order,
                withDeleted: withDeleted,
                fields: fields,
                and: and,
                or: or
            )
        )
    }

    public func create(assignments: [MedusaContracts5.Admin.Users.Roles.Request.Create.Assignments]? = nil) async throws(Medusa.Failure) {
        try await self.contract.admin.users.roles.create(id: self.id, MedusaContracts5.Admin.Users.Roles.Request.Create(assignments: assignments))
    }

    public func delete(assignments: [MedusaContracts5.Admin.Users.Roles.Request.DeleteIdRequest.Assignments]? = nil) async throws(Medusa.Failure) {
        try await self.contract.admin.users.roles.delete(id: self.id, MedusaContracts5.Admin.Users.Roles.Request.DeleteIdRequest(assignments: assignments))
    }
}
