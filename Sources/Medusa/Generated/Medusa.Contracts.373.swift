public import JSON
public import Medusa_Types

extension Medusa.Path.Store.Cart {
    public struct LineItem: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
        package let lineId: String
    }
}

extension Medusa.Path.Store.Cart {
    public func lineItem(_ lineId: String) -> Medusa.Path.Store.Cart.LineItem { .init(contract: contract, id: id, lineId: lineId) }
}

extension Medusa.Path.Store.Cart.LineItem {
    public func update(
        quantity: Double,
        fields: String? = nil,
        locale: String? = nil,
        metadata: JSON? = nil,
        additionalData: JSON? = nil,
        xMedusaLocale: String? = nil
    ) async throws(Medusa.Failure) -> Medusa.StoreCartResponse {
        try await self.contract.store.carts.lineItems.update(
            id: self.id,
            lineId: self.lineId,
            MedusaContracts.API.Store.Carts.LineItems.Request.UpdateQuery(fields: fields, locale: locale),
            MedusaContracts.API.Store.Carts.LineItems.Request.UpdateHeaders(xMedusaLocale: xMedusaLocale),
            MedusaContracts.API.Store.Carts.LineItems.Request.Update(quantity: quantity, metadata: metadata, additionalData: additionalData)
        )
    }

    public func delete(fields: String? = nil, locale: String? = nil, xMedusaLocale: String? = nil) async throws(Medusa.Failure) -> MedusaContracts.API.Store.Carts.LineItems.Reply.Delete {
        try await self.contract.store.carts.lineItems.delete(
            id: self.id,
            lineId: self.lineId,
            MedusaContracts.API.Store.Carts.LineItems.Request.DeleteQuery(fields: fields, locale: locale),
            MedusaContracts.API.Store.Carts.LineItems.Request.DeleteHeaders(xMedusaLocale: xMedusaLocale)
        )
    }
}
