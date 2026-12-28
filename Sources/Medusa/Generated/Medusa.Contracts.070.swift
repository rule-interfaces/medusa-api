import Medusa_Contracts_2
public import Medusa_Types
public import Medusa_Types_1

extension Medusa.Path.Admin.Events.Failed.Item {
    public struct Payload: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Admin.Events.Failed.Item {
    public var payload: Medusa.Path.Admin.Events.Failed.Item.Payload { .init(contract: contract, id: id) }
}

extension Medusa.Path.Admin.Events.Failed.Item.Payload {
    public func get() async throws(Medusa.Failure) -> Medusa.AdminFailedEventPayloadResponse { try await self.contract.admin.events.failed.payload.get(id: self.id) }
}
