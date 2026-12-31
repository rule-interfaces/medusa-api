public import JSON
import Medusa_Contracts_5
public import Medusa_Types
public import Medusa_Types_2

extension Medusa.Path.Admin.Users {
    public struct Me: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Admin.Users {
    public var me: Medusa.Path.Admin.Users.Me { .init(contract: contract) }
}

extension Medusa.Path.Admin.Users.Me {
    public func get(fields: String? = nil) async throws(Medusa.Failure) -> Medusa.AdminUserResponse {
        try await self.contract.admin.users.me.get(MedusaContracts5.Admin.Users.Me.Request.GetQuery(fields: fields))
    }

    public func update(firstName: String? = nil, lastName: String? = nil, avatarUrl: String? = nil, metadata: JSON? = nil) async throws(Medusa.Failure) -> Medusa.AdminUserResponse {
        try await self.contract.admin.users.me.update(MedusaContracts5.Admin.Users.Me.Request.Update(firstName: firstName, lastName: lastName, avatarUrl: avatarUrl, metadata: metadata))
    }
}
