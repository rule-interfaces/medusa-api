public import Medusa_Types
public import Medusa_Types_2

extension Medusa.Path.Store.Order.Transfer {
    public struct Accept: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Store.Order.Transfer {
    public var accept: Medusa.Path.Store.Order.Transfer.Accept { .init(contract: contract, id: id) }
}

extension Medusa.Path.Store.Order.Transfer.Accept {
    public func create(token: String, fields: String? = nil, locale: String? = nil, xMedusaLocale: String? = nil) async throws(Medusa.Failure) -> Medusa.StoreOrderResponse {
        try await self.contract.store.orders.transfer.accept.create(
            id: self.id,
            MedusaContracts.API.Store.Orders.Transfer.Accept.Request.CreateQuery(fields: fields, locale: locale),
            MedusaContracts.API.Store.Orders.Transfer.Accept.Request.CreateHeaders(xMedusaLocale: xMedusaLocale),
            MedusaContracts.API.Store.Orders.Transfer.Accept.Request.Create(token: token)
        )
    }
}
