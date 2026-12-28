public import Medusa_Contracts_3
public import Medusa_Types

extension Medusa.Path.Admin.Order {
    public struct Transfer: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Admin.Order {
    public var transfer: Medusa.Path.Admin.Order.Transfer { .init(contract: contract, id: id) }
}

extension Medusa.Path.Admin.Order.Transfer {
    public func callAsFunction(
        _ query: MedusaContracts3.Admin.Orders.Transfer.RequestValues.CallAsFunctionQuery,
        _ request: MedusaContracts3.Admin.Orders.Transfer.RequestValues.CallAsFunction
    ) async throws(Medusa.Failure) -> Medusa.AdminOrderResponse {
        try await self.contract.admin.orders.transfer(id: self.id, query, request)
    }
}
