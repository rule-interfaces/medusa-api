public import Medusa_Contracts_2

extension Medusa.Path.Admin.Events {
    public struct Delivered: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Admin.Events {
    public var delivered: Medusa.Path.Admin.Events.Delivered { .init(contract: contract) }
}

extension Medusa.Path.Admin.Events.Delivered {
    public func list(
        limit: Double? = nil,
        offset: Double? = nil,
        id: MedusaContracts2.Admin.Events.Delivered.Request.ListQuery.Id? = nil,
        name: MedusaContracts2.Admin.Events.Delivered.Request.ListQuery.Name? = nil,
        subscriberId: MedusaContracts2.Admin.Events.Delivered.Request.ListQuery.SubscriberId? = nil,
        order: String? = nil,
        deliveredAt: MedusaContracts2.Admin.Events.Delivered.Request.ListQuery.DeliveredAt? = nil
    ) async throws(Medusa.Failure) -> MedusaContracts2.Admin.Events.Delivered.Reply.List {
        try await self.contract.admin.events.delivered.list(
            MedusaContracts2.Admin.Events.Delivered.Request.ListQuery(limit: limit, offset: offset, id: id, name: name, subscriberId: subscriberId, order: order, deliveredAt: deliveredAt)
        )
    }
}
