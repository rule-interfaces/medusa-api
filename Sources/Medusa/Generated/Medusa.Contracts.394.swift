public import Medusa_Types
public import Medusa_Types_2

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
    public func get(locale: String? = nil, xMedusaLocale: String? = nil) async throws(Medusa.Failure) -> Medusa.StoreStoreCreditAccountResponse {
        try await self.contract.store.storeCreditAccounts.get(
            id: self.id,
            MedusaContracts.API.Store.StoreCreditAccounts.Request.GetQuery(locale: locale),
            MedusaContracts.API.Store.StoreCreditAccounts.Request.GetHeaders(xMedusaLocale: xMedusaLocale)
        )
    }
}
