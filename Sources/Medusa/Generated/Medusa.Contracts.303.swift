import Medusa_Contracts_5
public import Medusa_Types
public import Medusa_Types_1

extension Medusa.Path.Admin.User {
    public struct AuthProviders: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Admin.User {
    public var authProviders: Medusa.Path.Admin.User.AuthProviders { .init(contract: contract, id: id) }
}

extension Medusa.Path.Admin.User.AuthProviders {
    public func get() async throws(Medusa.Failure) -> Medusa.AdminUserAuthProvidersResponse { try await self.contract.admin.users.authProviders.get(id: self.id) }
}
