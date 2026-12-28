public import Medusa_Contracts_2
public import Medusa_Types
public import Medusa_Types_1

extension Medusa.Path.Admin {
    public struct Notifications: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Admin {
    public var notifications: Medusa.Path.Admin.Notifications { .init(contract: contract) }
}

extension Medusa.Path.Admin.Notifications {
    public func list(
        fields: String? = nil,
        offset: Double? = nil,
        limit: Double? = nil,
        order: String? = nil,
        q: String? = nil,
        id: MedusaContracts2.Admin.Notifications.Request.ListQuery.Id? = nil,
        channel: MedusaContracts2.Admin.Notifications.Request.ListQuery.Channel? = nil,
        and: [[String: String]]? = nil,
        or: [[String: String]]? = nil,
        withDeleted: Bool? = nil,
        to: MedusaContracts2.Admin.Notifications.Request.ListQuery.To? = nil
    ) async throws(Medusa.Failure) -> Medusa.AdminNotificationListResponse {
        try await self.contract.admin.notifications.list(
            MedusaContracts2.Admin.Notifications.Request.ListQuery(
                fields: fields,
                offset: offset,
                limit: limit,
                order: order,
                q: q,
                id: id,
                channel: channel,
                and: and,
                or: or,
                withDeleted: withDeleted,
                to: to
            )
        )
    }
}
