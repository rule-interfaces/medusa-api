public import Medusa_Types

extension Medusa.Path.Store {
    public struct Customers: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Store {
    public var customers: Medusa.Path.Store.Customers { .init(contract: contract) }
}

extension Medusa.Path.Store.Customers {
    public func create(
        _ query: MedusaContracts.API.Store.Customers.Request.CreateQuery,
        _ headers: MedusaContracts.API.Store.Customers.Request.CreateHeaders,
        _ request: MedusaContracts.API.Store.Customers.Request.Create
    ) async throws(Medusa.Failure) -> Medusa.StoreCustomerResponse {
        try await self.contract.store.customers.create(query, headers, request)
    }
}
