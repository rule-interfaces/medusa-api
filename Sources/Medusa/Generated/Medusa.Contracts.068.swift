import Medusa_Contracts_2
public import Medusa_Types
public import Medusa_Types_2

extension Medusa.Path.Admin.Events.Failed {
    public struct Item: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Admin.Events.Failed {
    public func callAsFunction(_ id: String) -> Medusa.Path.Admin.Events.Failed.Item { .init(contract: contract, id: id) }
}

extension Medusa.Path.Admin.Events.Failed.Item {
    public func get() async throws(Medusa.Failure) -> Medusa.AdminFailedEventResponse { try await self.contract.admin.events.failed.get(id: self.id) }
}
