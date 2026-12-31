public import Medusa_Types
public import Medusa_Types_2

extension Medusa.Path.Store.Order.Transfer {
    public struct Cancel: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Store.Order.Transfer {
    public var cancel: Medusa.Path.Store.Order.Transfer.Cancel { .init(contract: contract, id: id) }
}

extension Medusa.Path.Store.Order.Transfer.Cancel {
    public func create(fields: String? = nil, locale: String? = nil, xMedusaLocale: String? = nil) async throws(Medusa.Failure) -> Medusa.StoreOrderResponse {
        try await self.contract.store.orders.transfer.cancel.create(
            id: self.id,
            MedusaContracts.API.Store.Orders.Transfer.Cancel.Request.CreateQuery(fields: fields, locale: locale),
            MedusaContracts.API.Store.Orders.Transfer.Cancel.Request.CreateHeaders(xMedusaLocale: xMedusaLocale)
        )
    }
}
