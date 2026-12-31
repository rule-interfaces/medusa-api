public import JSON
import Medusa_Contracts_5
public import Medusa_Types
public import Medusa_Types_1
public import Medusa_Types_2

extension Medusa.Path.Admin {
    public struct User: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Admin {
    public func user(_ id: String) -> Medusa.Path.Admin.User { .init(contract: contract, id: id) }
}

extension Medusa.Path.Admin.User {
    public func get(fields: String? = nil) async throws(Medusa.Failure) -> Medusa.AdminUserResponse {
        try await self.contract.admin.users.get(id: self.id, MedusaContracts5.Admin.Users.Request.GetQuery(fields: fields))
    }

    public func update(
        fields: String? = nil,
        firstName: String? = nil,
        lastName: String? = nil,
        avatarUrl: String? = nil,
        metadata: JSON? = nil
    ) async throws(Medusa.Failure) -> Medusa.AdminUserResponse {
        try await self.contract.admin.users.update(
            id: self.id,
            MedusaContracts5.Admin.Users.Request.UpdateQuery(fields: fields),
            MedusaContracts5.Admin.Users.Request.Update(firstName: firstName, lastName: lastName, avatarUrl: avatarUrl, metadata: metadata)
        )
    }

    public func delete() async throws(Medusa.Failure) -> Medusa.AdminUserDeleteResponse { try await self.contract.admin.users.delete(id: self.id) }

    public func resetPassword() async throws(Medusa.Failure) -> Medusa.AdminUserResetPasswordTokenResponse { try await self.contract.admin.users.resetPassword(id: self.id) }
}
