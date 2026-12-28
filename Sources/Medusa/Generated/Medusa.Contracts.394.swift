public import Medusa_Types

extension Medusa.Path.Store {
    public struct ShippingOption: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Store {
    public func shippingOption(_ id: String) -> Medusa.Path.Store.ShippingOption { .init(contract: contract, id: id) }
}

extension Medusa.Path.Store.ShippingOption {
    public func calculate(
        _ query: MedusaContracts.API.Store.ShippingOptions.Request.CalculateQuery,
        _ headers: MedusaContracts.API.Store.ShippingOptions.Request.CalculateHeaders,
        _ request: MedusaContracts.API.Store.ShippingOptions.Request.Calculate
    ) async throws(Medusa.Failure) -> Medusa.StoreShippingOptionResponse {
        try await self.contract.store.shippingOptions.calculate(id: self.id, query, headers, request)
    }
}
