public import Medusa_Contracts_2
public import Medusa_Types

extension Medusa.Path.Admin.Events {
    public struct Queue: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Admin.Events {
    public var queue: Medusa.Path.Admin.Events.Queue { .init(contract: contract) }
}

extension Medusa.Path.Admin.Events.Queue {
    public func list(
        limit: Double? = nil,
        offset: Double? = nil,
        name: MedusaContracts2.Admin.Events.Queue.Request.ListQuery.Name? = nil,
        state: MedusaContracts2.Admin.Events.Queue.Request.ListQuery.State? = nil,
        orderingKey: MedusaContracts2.Admin.Events.Queue.Request.ListQuery.OrderingKey? = nil
    ) async throws(Medusa.Failure) -> MedusaContracts2.Admin.Events.Queue.Reply.List {
        try await self.contract.admin.events.queue.list(MedusaContracts2.Admin.Events.Queue.Request.ListQuery(limit: limit, offset: offset, name: name, state: state, orderingKey: orderingKey))
    }
}
