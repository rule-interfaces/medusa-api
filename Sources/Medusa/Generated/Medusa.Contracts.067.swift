public import Medusa_Contracts_2
public import Medusa_Types
public import Medusa_Types_1

extension Medusa.Path.Admin.Events.Failed {
    public struct Retry: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Admin.Events.Failed {
    public var retry: Medusa.Path.Admin.Events.Failed.Retry { .init(contract: contract) }
}

extension Medusa.Path.Admin.Events.Failed.Retry {
    public func create(_ request: MedusaContracts2.Admin.Events.Failed.Retry.Request.CreateBody) async throws(Medusa.Failure) -> Medusa.AdminRetryFailedEventsResponse {
        try await self.contract.admin.events.failed.retry.create(request)
    }
}
