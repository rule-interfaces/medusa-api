public import Medusa_Contracts_3
public import Medusa_Types

extension Medusa.Path.Admin.Order {
    public struct LineItems: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Admin.Order {
    public var lineItems: Medusa.Path.Admin.Order.LineItems { .init(contract: contract, id: id) }
}

extension Medusa.Path.Admin.Order.LineItems {
    public func get(
        fields: String? = nil,
        id: MedusaContracts3.Admin.Orders.LineItems.Request.GetQuery.Id? = nil,
        itemId: MedusaContracts3.Admin.Orders.LineItems.Request.GetQuery.ItemId? = nil,
        version: MedusaContracts3.Admin.Orders.LineItems.Request.GetQuery.Version? = nil
    ) async throws(Medusa.Failure) -> MedusaContracts3.Admin.Orders.LineItems.Reply.Get {
        try await self.contract.admin.orders.lineItems.get(id: self.id, MedusaContracts3.Admin.Orders.LineItems.Request.GetQuery(fields: fields, id: id, itemId: itemId, version: version))
    }
}
