public import Medusa_Types

extension Medusa.Path.Store {
    public struct ReturnReason: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Store {
    public func returnReason(_ id: String) -> Medusa.Path.Store.ReturnReason { .init(contract: contract, id: id) }
}

extension Medusa.Path.Store.ReturnReason {
    public func get(
        _ query: MedusaContracts.API.Store.ReturnReasons.Request.GetQuery,
        _ headers: MedusaContracts.API.Store.ReturnReasons.Request.GetHeaders
    ) async throws(Medusa.Failure) -> Medusa.StoreReturnReasonResponse {
        try await self.contract.store.returnReasons.get(id: self.id, query, headers)
    }
}
