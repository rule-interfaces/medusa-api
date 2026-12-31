public import JSON
public import Medusa_Types
public import Medusa_Types_2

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
        cartId: String,
        locale: String? = nil,
        fields: String? = nil,
        data: JSON? = nil,
        xMedusaLocale: String? = nil
    ) async throws(Medusa.Failure) -> Medusa.StoreShippingOptionResponse {
        try await self.contract.store.shippingOptions.calculate(
            id: self.id,
            MedusaContracts.API.Store.ShippingOptions.Request.CalculateQuery(locale: locale, fields: fields),
            MedusaContracts.API.Store.ShippingOptions.Request.CalculateHeaders(xMedusaLocale: xMedusaLocale),
            MedusaContracts.API.Store.ShippingOptions.Request.Calculate(cartId: cartId, data: data)
        )
    }
}
