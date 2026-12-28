public import Medusa_Types

extension Medusa.Path.Store.StoreCreditAccounts {
    public struct Claim: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Store.StoreCreditAccounts {
    public var claim: Medusa.Path.Store.StoreCreditAccounts.Claim { .init(contract: contract) }
}

extension Medusa.Path.Store.StoreCreditAccounts.Claim {
    public func create(
        _ query: MedusaContracts.API.Store.StoreCreditAccounts.Claim.Request.CreateQuery,
        _ headers: MedusaContracts.API.Store.StoreCreditAccounts.Claim.Request.CreateHeaders,
        _ request: MedusaContracts.API.Store.StoreCreditAccounts.Claim.Request.Create
    ) async throws(Medusa.Failure) -> Medusa.StoreClaimStoreCreditAccountResponse {
        try await self.contract.store.storeCreditAccounts.claim.create(query, headers, request)
    }
}
