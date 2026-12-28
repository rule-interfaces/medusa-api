public import Medusa_Types

extension Medusa.Path.Store {
    public struct Cart: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Store {
    public func cart(_ id: String) -> Medusa.Path.Store.Cart { .init(contract: contract, id: id) }
}

extension Medusa.Path.Store.Cart {
    public func get(_ query: MedusaContracts.API.Store.Carts.Request.GetQuery, _ headers: MedusaContracts.API.Store.Carts.Request.GetHeaders) async throws(Medusa.Failure) -> Medusa.StoreCartResponse {
        try await self.contract.store.carts.get(id: self.id, query, headers)
    }

    public func update(
        _ query: MedusaContracts.API.Store.Carts.Request.UpdateQuery,
        _ headers: MedusaContracts.API.Store.Carts.Request.UpdateHeaders,
        _ request: MedusaContracts.API.Store.Carts.Request.Update
    ) async throws(Medusa.Failure) -> MedusaContracts.API.Store.Carts.Reply.Update {
        try await self.contract.store.carts.update(id: self.id, query, headers, request)
    }

    public func complete(
        _ query: MedusaContracts.API.Store.Carts.Request.CompleteQuery,
        _ headers: MedusaContracts.API.Store.Carts.Request.CompleteHeaders
    ) async throws(Medusa.Failure) -> MedusaContracts.API.Store.Carts.Reply.Complete {
        try await self.contract.store.carts.complete(id: self.id, query, headers)
    }

    public func customer(
        _ query: MedusaContracts.API.Store.Carts.Request.CustomerQuery,
        _ headers: MedusaContracts.API.Store.Carts.Request.CustomerHeaders,
        _ request: MedusaContracts.API.Store.Carts.Request.Customer
    ) async throws(Medusa.Failure) -> Medusa.StoreCartResponse {
        try await self.contract.store.carts.customer(id: self.id, query, headers, request)
    }

    public func shippingMethods(
        _ query: MedusaContracts.API.Store.Carts.Request.ShippingMethodsQuery,
        _ headers: MedusaContracts.API.Store.Carts.Request.ShippingMethodsHeaders,
        _ request: MedusaContracts.API.Store.Carts.Request.ShippingMethodsBody
    ) async throws(Medusa.Failure) -> Medusa.StoreCartResponse {
        try await self.contract.store.carts.shippingMethods(id: self.id, query, headers, request)
    }

    public func storeCredits(
        _ query: MedusaContracts.API.Store.Carts.Request.StoreCreditsQuery,
        _ headers: MedusaContracts.API.Store.Carts.Request.StoreCreditsHeaders,
        _ request: MedusaContracts.API.Store.Carts.Request.StoreCredits
    ) async throws(Medusa.Failure) -> Medusa.StoreCartResponse {
        try await self.contract.store.carts.storeCredits(id: self.id, query, headers, request)
    }

    public func taxes(
        _ query: MedusaContracts.API.Store.Carts.Request.TaxesQuery,
        _ headers: MedusaContracts.API.Store.Carts.Request.TaxesHeaders
    ) async throws(Medusa.Failure) -> Medusa.StoreCartResponse {
        try await self.contract.store.carts.taxes(id: self.id, query, headers)
    }
}
