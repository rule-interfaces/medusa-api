import Medusa_Contracts_3
public import Medusa_Types
public import Medusa_Types_2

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
        customerId: String,
        fields: String? = nil,
        version: Double? = nil,
        description: String? = nil,
        internalNote: String? = nil,
        updateOrderEmail: Bool? = nil
    ) async throws(Medusa.Failure) -> Medusa.AdminOrderResponse {
        try await self.contract.admin.orders.transfer(
            id: self.id,
            MedusaContracts3.Admin.Orders.Transfer.RequestValues.CallAsFunctionQuery(fields: fields, version: version),
            MedusaContracts3.Admin.Orders.Transfer.RequestValues.CallAsFunction(customerId: customerId, description: description, internalNote: internalNote, updateOrderEmail: updateOrderEmail)
        )
    }
}
