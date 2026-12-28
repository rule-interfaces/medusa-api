public import Medusa_Contracts_2
public import Medusa_Types

extension Medusa.Path.Admin.Events {
    public struct Failed: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Admin.Events {
    public var failed: Medusa.Path.Admin.Events.Failed { .init(contract: contract) }
}

extension Medusa.Path.Admin.Events.Failed {
    public func list(
        limit: Double? = nil,
        offset: Double? = nil,
        order: String? = nil,
        id: MedusaContracts2.Admin.Events.Failed.Request.ListQuery.Id? = nil,
        name: MedusaContracts2.Admin.Events.Failed.Request.ListQuery.Name? = nil,
        subscriberId: MedusaContracts2.Admin.Events.Failed.Request.ListQuery.SubscriberId? = nil,
        failedAt: MedusaContracts2.Admin.Events.Failed.Request.ListQuery.FailedAt? = nil
    ) async throws(Medusa.Failure) -> MedusaContracts2.Admin.Events.Failed.Reply.List {
        try await self.contract.admin.events.failed.list(
            MedusaContracts2.Admin.Events.Failed.Request.ListQuery(limit: limit, offset: offset, order: order, id: id, name: name, subscriberId: subscriberId, failedAt: failedAt)
        )
    }
}
