public import JSON
public import Medusa_Types

extension Medusa.Path.Store.Cart {
    public struct LineItems: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Store.Cart {
    public var lineItems: Medusa.Path.Store.Cart.LineItems { .init(contract: contract, id: id) }
}

extension Medusa.Path.Store.Cart.LineItems {
    public func create(
        variantId: String,
        quantity: Double,
        fields: String? = nil,
        locale: String? = nil,
        metadata: JSON? = nil,
        additionalData: JSON? = nil,
        xMedusaLocale: String? = nil
    ) async throws(Medusa.Failure) -> Medusa.StoreCartResponse {
        try await self.contract.store.carts.lineItems.create(
            id: self.id,
            MedusaContracts.API.Store.Carts.LineItems.Request.CreateQuery(fields: fields, locale: locale),
            MedusaContracts.API.Store.Carts.LineItems.Request.CreateHeaders(xMedusaLocale: xMedusaLocale),
            MedusaContracts.API.Store.Carts.LineItems.Request.Create(variantId: variantId, quantity: quantity, metadata: metadata, additionalData: additionalData)
        )
    }
}
