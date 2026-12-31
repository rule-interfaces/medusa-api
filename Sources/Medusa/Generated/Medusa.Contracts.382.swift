public import Medusa_Types
public import Medusa_Types_2

extension Medusa.Path.Store.Order.Transfer {
    public struct Request: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Store.Order.Transfer {
    public var request: Medusa.Path.Store.Order.Transfer.Request { .init(contract: contract, id: id) }
}

extension Medusa.Path.Store.Order.Transfer.Request {
    public func create(
        fields: String? = nil,
        locale: String? = nil,
        description: String? = nil,
        updateOrderEmail: Bool? = nil,
        xMedusaLocale: String? = nil
    ) async throws(Medusa.Failure) -> Medusa.StoreOrderResponse {
        try await self.contract.store.orders.transfer.request.create(
            id: self.id,
            MedusaContracts.API.Store.Orders.Transfer.Request.Request.CreateQuery(fields: fields, locale: locale),
            MedusaContracts.API.Store.Orders.Transfer.Request.Request.CreateHeaders(xMedusaLocale: xMedusaLocale),
            MedusaContracts.API.Store.Orders.Transfer.Request.Request.Create(description: description, updateOrderEmail: updateOrderEmail)
        )
    }
}
