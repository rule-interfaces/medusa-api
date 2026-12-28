public import Medusa_Types

extension Medusa.Path.Store {
    public struct StoreCreditAccount: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Store {
    public func storeCreditAccount(_ id: String) -> Medusa.Path.Store.StoreCreditAccount { .init(contract: contract, id: id) }
}

extension Medusa.Path.Store.StoreCreditAccount {
    public func get(
        _ query: MedusaContracts.API.Store.StoreCreditAccounts.Request.GetQuery,
        _ headers: MedusaContracts.API.Store.StoreCreditAccounts.Request.GetHeaders
    ) async throws(Medusa.Failure) -> Medusa.StoreStoreCreditAccountResponse {
        try await self.contract.store.storeCreditAccounts.get(id: self.id, query, headers)
    }
}
