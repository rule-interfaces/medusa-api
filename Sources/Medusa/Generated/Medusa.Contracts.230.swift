import Medusa_Contracts_3
public import Medusa_Types
public import Medusa_Types_2

extension Medusa.Path.Admin.Order.Transfer {
    public struct Cancel: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Admin.Order.Transfer {
    public var cancel: Medusa.Path.Admin.Order.Transfer.Cancel { .init(contract: contract, id: id) }
}

extension Medusa.Path.Admin.Order.Transfer.Cancel {
    public func create(fields: String? = nil, version: Double? = nil) async throws(Medusa.Failure) -> Medusa.AdminOrderResponse {
        try await self.contract.admin.orders.transfer.cancel.create(id: self.id, MedusaContracts3.Admin.Orders.Transfer.Cancel.Request.CreateQuery(fields: fields, version: version))
    }
}
