public import Medusa_Types

extension Medusa.Path.Store {
    public struct ReturnReasons: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Store {
    public var returnReasons: Medusa.Path.Store.ReturnReasons { .init(contract: contract) }
}

extension Medusa.Path.Store.ReturnReasons {
    public func list(
        _ query: MedusaContracts.API.Store.ReturnReasons.Request.ListQuery,
        _ headers: MedusaContracts.API.Store.ReturnReasons.Request.ListHeaders
    ) async throws(Medusa.Failure) -> MedusaContracts.API.Store.ReturnReasons.Reply.List {
        try await self.contract.store.returnReasons.list(query, headers)
    }
}
