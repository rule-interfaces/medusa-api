public import Medusa_Types

extension Medusa.Path.Store.Customers {
    public struct Me: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Store.Customers {
    public var me: Medusa.Path.Store.Customers.Me { .init(contract: contract) }
}

extension Medusa.Path.Store.Customers.Me {
    public func get(
        _ query: MedusaContracts.API.Store.Customers.Me.Request.GetQuery,
        _ headers: MedusaContracts.API.Store.Customers.Me.Request.GetHeaders
    ) async throws(Medusa.Failure) -> Medusa.StoreCustomerResponse {
        try await self.contract.store.customers.me.get(query, headers)
    }

    public func update(
        _ query: MedusaContracts.API.Store.Customers.Me.Request.UpdateQuery,
        _ headers: MedusaContracts.API.Store.Customers.Me.Request.UpdateHeaders,
        _ request: MedusaContracts.API.Store.Customers.Me.Request.Update
    ) async throws(Medusa.Failure) -> Medusa.StoreCustomerResponse {
        try await self.contract.store.customers.me.update(query, headers, request)
    }
}
