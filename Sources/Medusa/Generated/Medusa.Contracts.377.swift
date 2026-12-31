public import Medusa_Types
public import Medusa_Types_2

extension Medusa.Path.Store {
    public struct Order: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Store {
    public func order(_ id: String) -> Medusa.Path.Store.Order { .init(contract: contract, id: id) }
}

extension Medusa.Path.Store.Order {
    public func get(fields: String? = nil, locale: String? = nil, xMedusaLocale: String? = nil) async throws(Medusa.Failure) -> Medusa.StoreOrderResponse {
        try await self.contract.store.orders.get(
            id: self.id,
            MedusaContracts.API.Store.Orders.Request.GetQuery(fields: fields, locale: locale),
            MedusaContracts.API.Store.Orders.Request.GetHeaders(xMedusaLocale: xMedusaLocale)
        )
    }
}
