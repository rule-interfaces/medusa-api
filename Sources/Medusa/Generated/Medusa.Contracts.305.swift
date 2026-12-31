import Medusa_Contracts_5
public import Medusa_Types

extension Medusa.Path.Admin.User {
    public struct Role: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
        package let roleId: String
    }
}

extension Medusa.Path.Admin.User {
    public func role(_ roleId: String) -> Medusa.Path.Admin.User.Role { .init(contract: contract, id: id, roleId: roleId) }
}

extension Medusa.Path.Admin.User.Role {
    public func delete(scope: String? = nil, scopeId: String? = nil) async throws(Medusa.Failure) {
        try await self.contract.admin.users.roles.delete(id: self.id, roleId: self.roleId, MedusaContracts5.Admin.Users.Roles.Request.DeleteIdRoleId(scope: scope, scopeId: scopeId))
    }
}
