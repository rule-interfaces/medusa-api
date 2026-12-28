import Medusa_Contracts_2
public import Medusa_Types
public import Medusa_Types_1

extension Medusa.Path.Admin.Events.Failed {
    public struct Discard: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Admin.Events.Failed {
    public var discard: Medusa.Path.Admin.Events.Failed.Discard { .init(contract: contract) }
}

extension Medusa.Path.Admin.Events.Failed.Discard {
    public func create(ids: [String]) async throws(Medusa.Failure) -> Medusa.AdminDiscardFailedEventsResponse {
        try await self.contract.admin.events.failed.discard.create(MedusaContracts2.Admin.Events.Failed.Discard.Request.Create(ids: ids))
    }
}
