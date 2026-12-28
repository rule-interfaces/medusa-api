public import Medusa_Contracts_2
public import Medusa_Types
public import Medusa_Types_1

extension Medusa.Path.Admin.Events.Failed.Retry {
    public struct Preview: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Admin.Events.Failed.Retry {
    public var preview: Medusa.Path.Admin.Events.Failed.Retry.Preview { .init(contract: contract) }
}

extension Medusa.Path.Admin.Events.Failed.Retry.Preview {
    public func create(_ request: MedusaContracts2.Admin.Events.Failed.Retry.Preview.Request.CreateBody) async throws(Medusa.Failure) -> Medusa.AdminRetryFailedEventsPreviewResponse {
        try await self.contract.admin.events.failed.retry.preview.create(request)
    }
}
