import Medusa_Contracts_2
public import Medusa_Types
public import Medusa_Types_1

extension Medusa.Path.Admin.Events {
    public struct Summary: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Admin.Events {
    public var summary: Medusa.Path.Admin.Events.Summary { .init(contract: contract) }
}

extension Medusa.Path.Admin.Events.Summary {
    public func get() async throws(Medusa.Failure) -> Medusa.AdminEventSummaryResponse { try await self.contract.admin.events.summary.get() }
}
