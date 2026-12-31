public import Medusa_Types
public import Medusa_Types_2

extension Medusa.Path.Auth.Customer {
    public struct Providers: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Auth.Customer {
    public var providers: Medusa.Path.Auth.Customer.Providers { .init(contract: contract) }
}

extension Medusa.Path.Auth.Customer.Providers {
    public func get() async throws(Medusa.Failure) -> Medusa.AuthProvidersListResponse { try await self.contract.auth.customer.providers.get() }
}
