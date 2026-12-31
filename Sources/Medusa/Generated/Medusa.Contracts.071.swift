import Medusa_Contracts_2
public import Medusa_Types
public import Medusa_Types_1

extension Medusa.Path.Admin.Events {
    public struct Subscribers: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Admin.Events {
    public var subscribers: Medusa.Path.Admin.Events.Subscribers { .init(contract: contract) }
}

extension Medusa.Path.Admin.Events.Subscribers {
    public func list() async throws(Medusa.Failure) -> Medusa.AdminEventSubscriberListResponse { try await self.contract.admin.events.subscribers.list() }
}
