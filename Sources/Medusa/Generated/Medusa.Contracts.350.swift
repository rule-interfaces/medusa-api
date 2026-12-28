public import Medusa_Types

extension Medusa.Path.Store.Customers.Me {
    public struct Addresses: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Store.Customers.Me {
    public var addresses: Medusa.Path.Store.Customers.Me.Addresses { .init(contract: contract) }
}

extension Medusa.Path.Store.Customers.Me.Addresses {
    public func list(
        _ query: MedusaContracts.API.Store.Customers.Me.Addresses.Request.ListQuery,
        _ headers: MedusaContracts.API.Store.Customers.Me.Addresses.Request.ListHeaders
    ) async throws(Medusa.Failure) -> Medusa.StoreCustomerAddressListResponse {
        try await self.contract.store.customers.me.addresses.list(query, headers)
    }

    public func create(
        _ query: MedusaContracts.API.Store.Customers.Me.Addresses.Request.CreateQuery,
        _ headers: MedusaContracts.API.Store.Customers.Me.Addresses.Request.CreateHeaders,
        _ request: MedusaContracts.API.Store.Customers.Me.Addresses.Request.Create
    ) async throws(Medusa.Failure) -> Medusa.StoreCustomerResponse {
        try await self.contract.store.customers.me.addresses.create(query, headers, request)
    }
}
