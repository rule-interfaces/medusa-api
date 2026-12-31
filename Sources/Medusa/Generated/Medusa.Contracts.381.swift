public import Medusa_Types
public import Medusa_Types_2

extension Medusa.Path.Store.Order.Transfer {
    public struct Decline: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Store.Order.Transfer {
    public var decline: Medusa.Path.Store.Order.Transfer.Decline { .init(contract: contract, id: id) }
}

extension Medusa.Path.Store.Order.Transfer.Decline {
    public func create(token: String, fields: String? = nil, locale: String? = nil, xMedusaLocale: String? = nil) async throws(Medusa.Failure) -> Medusa.StoreOrderResponse {
        try await self.contract.store.orders.transfer.decline.create(
            id: self.id,
            MedusaContracts.API.Store.Orders.Transfer.Decline.Request.CreateQuery(fields: fields, locale: locale),
            MedusaContracts.API.Store.Orders.Transfer.Decline.Request.CreateHeaders(xMedusaLocale: xMedusaLocale),
            MedusaContracts.API.Store.Orders.Transfer.Decline.Request.Create(token: token)
        )
    }
}
