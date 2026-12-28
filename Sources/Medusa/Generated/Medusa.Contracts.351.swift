public import Medusa_Types

extension Medusa.Path.Store.Customers.Me {
    public struct Address: Sendable {
        package let contract: MedusaContracts.API
        package let addressId: String
    }
}

extension Medusa.Path.Store.Customers.Me {
    public func address(_ addressId: String) -> Medusa.Path.Store.Customers.Me.Address { .init(contract: contract, addressId: addressId) }
}

extension Medusa.Path.Store.Customers.Me.Address {
    public func get(
        _ query: MedusaContracts.API.Store.Customers.Me.Addresses.Request.GetQuery,
        _ headers: MedusaContracts.API.Store.Customers.Me.Addresses.Request.GetHeaders
    ) async throws(Medusa.Failure) -> Medusa.StoreCustomerAddressResponse {
        try await self.contract.store.customers.me.addresses.get(addressId: self.addressId, query, headers)
    }

    public func update(
        _ query: MedusaContracts.API.Store.Customers.Me.Addresses.Request.UpdateQuery,
        _ headers: MedusaContracts.API.Store.Customers.Me.Addresses.Request.UpdateHeaders,
        _ request: MedusaContracts.API.Store.Customers.Me.Addresses.Request.Update
    ) async throws(Medusa.Failure) -> Medusa.StoreCustomerResponse {
        try await self.contract.store.customers.me.addresses.update(addressId: self.addressId, query, headers, request)
    }

    public func delete(
        _ query: MedusaContracts.API.Store.Customers.Me.Addresses.Request.DeleteQuery,
        _ headers: MedusaContracts.API.Store.Customers.Me.Addresses.Request.DeleteHeaders
    ) async throws(Medusa.Failure) -> MedusaContracts.API.Store.Customers.Me.Addresses.Reply.Delete {
        try await self.contract.store.customers.me.addresses.delete(addressId: self.addressId, query, headers)
    }
}
