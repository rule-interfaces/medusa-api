public import Medusa_Types
public import Medusa_Types_2

extension Medusa.Path.Store.StoreCreditAccounts {
    public struct Claim: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Store.StoreCreditAccounts {
    public var claim: Medusa.Path.Store.StoreCreditAccounts.Claim { .init(contract: contract) }
}

extension Medusa.Path.Store.StoreCreditAccounts.Claim {
    public func create(code: String, locale: String? = nil, xMedusaLocale: String? = nil) async throws(Medusa.Failure) -> Medusa.StoreClaimStoreCreditAccountResponse {
        try await self.contract.store.storeCreditAccounts.claim.create(
            MedusaContracts.API.Store.StoreCreditAccounts.Claim.Request.CreateQuery(locale: locale),
            MedusaContracts.API.Store.StoreCreditAccounts.Claim.Request.CreateHeaders(xMedusaLocale: xMedusaLocale),
            MedusaContracts.API.Store.StoreCreditAccounts.Claim.Request.Create(code: code)
        )
    }
}
