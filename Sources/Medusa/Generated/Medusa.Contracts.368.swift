public import Medusa_Types

extension Medusa.Path.Store {
    public struct StoreCreditAccounts: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Store {
    public var storeCreditAccounts: Medusa.Path.Store.StoreCreditAccounts { .init(contract: contract) }
}

extension Medusa.Path.Store.StoreCreditAccounts {
    public func list(
        _ query: MedusaContracts.API.Store.StoreCreditAccounts.Request.ListQuery,
        _ headers: MedusaContracts.API.Store.StoreCreditAccounts.Request.ListHeaders
    ) async throws(Medusa.Failure) -> Medusa.StoreStoreCreditAccountsResponse {
        try await self.contract.store.storeCreditAccounts.list(query, headers)
    }
}
