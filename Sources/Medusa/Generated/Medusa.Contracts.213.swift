import Medusa_Contracts_2
public import Medusa_Types
public import Medusa_Types_1

extension Medusa.Path.Admin {
    public struct Notification: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Admin {
    public func notification(_ id: String) -> Medusa.Path.Admin.Notification { .init(contract: contract, id: id) }
}

extension Medusa.Path.Admin.Notification {
    public func get(fields: String? = nil) async throws(Medusa.Failure) -> Medusa.AdminNotificationResponse {
        try await self.contract.admin.notifications.get(id: self.id, MedusaContracts2.Admin.Notifications.Request.GetQuery(fields: fields))
    }
}
