public import Medusa_Contracts_3
public import Medusa_Types

extension Medusa.Path.Admin.Order.Transfer {
    public struct Guest: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Admin.Order.Transfer {
    public var guest: Medusa.Path.Admin.Order.Transfer.Guest { .init(contract: contract, id: id) }
}

extension Medusa.Path.Admin.Order.Transfer.Guest {
    public func create(
        _ query: MedusaContracts3.Admin.Orders.Transfer.Guest.Request.CreateQuery,
        _ request: MedusaContracts3.Admin.Orders.Transfer.Guest.Request.Create
    ) async throws(Medusa.Failure) -> Medusa.AdminOrderResponse {
        try await self.contract.admin.orders.transfer.guest.create(id: self.id, query, request)
    }
}
