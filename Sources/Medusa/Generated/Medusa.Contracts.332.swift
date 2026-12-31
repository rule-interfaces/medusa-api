public import Medusa_Types
public import Medusa_Types_2

extension Medusa.Path.Auth.User {
    public struct Providers: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Auth.User {
    public var providers: Medusa.Path.Auth.User.Providers { .init(contract: contract) }
}

extension Medusa.Path.Auth.User.Providers {
    public func get() async throws(Medusa.Failure) -> Medusa.AuthProvidersListResponse { try await self.contract.auth.user.providers.get() }
}
