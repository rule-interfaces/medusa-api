public import Medusa_Contracts_3
public import Medusa_Types

extension Medusa.Path.Admin.Order {
    public struct Fulfillments: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Admin.Order {
    public var fulfillments: Medusa.Path.Admin.Order.Fulfillments { .init(contract: contract, id: id) }
}

extension Medusa.Path.Admin.Order.Fulfillments {
    public func create(
        _ query: MedusaContracts3.Admin.Orders.Fulfillments.Request.CreateQuery,
        _ request: MedusaContracts3.Admin.Orders.Fulfillments.Request.Create
    ) async throws(Medusa.Failure) -> Medusa.AdminOrderResponse {
        try await self.contract.admin.orders.fulfillments.create(id: self.id, query, request)
    }
}
