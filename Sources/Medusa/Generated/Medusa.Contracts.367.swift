public import Medusa_Types

extension Medusa.Path.Store {
    public struct ShippingOptions: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Store {
    public var shippingOptions: Medusa.Path.Store.ShippingOptions { .init(contract: contract) }
}

extension Medusa.Path.Store.ShippingOptions {
    public func get(
        _ query: MedusaContracts.API.Store.ShippingOptions.Request.GetQuery,
        _ headers: MedusaContracts.API.Store.ShippingOptions.Request.GetHeaders
    ) async throws(Medusa.Failure) -> Medusa.StoreShippingOptionListResponse {
        try await self.contract.store.shippingOptions.get(query, headers)
    }
}
