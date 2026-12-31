public import Medusa_Contracts_3
public import Medusa_Types_2

extension Medusa.Path.Admin.Order {
    public struct Changes: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Admin.Order {
    public var changes: Medusa.Path.Admin.Order.Changes { .init(contract: contract, id: id) }
}

extension Medusa.Path.Admin.Order.Changes {
    public func get(
        fields: String? = nil,
        createdAt: MedusaContracts3.Admin.Orders.Changes.Request.GetQuery.CreatedAt? = nil,
        updatedAt: MedusaContracts3.Admin.Orders.Changes.Request.GetQuery.UpdatedAt? = nil,
        deletedAt: MedusaContracts3.Admin.Orders.Changes.Request.GetQuery.DeletedAt? = nil,
        id: MedusaContracts3.Admin.Orders.Changes.Request.GetQuery.Id? = nil,
        status: MedusaContracts3.Admin.Orders.Changes.Request.GetQuery.Status? = nil,
        changeType: MedusaContracts3.Admin.Orders.Changes.Request.GetQuery.ChangeType? = nil,
        and: [[String: String]]? = nil,
        or: [[String: String]]? = nil
    ) async throws(Medusa.Failure) -> Medusa.AdminOrderChangesResponse {
        try await self.contract.admin.orders.changes.get(
            id: self.id,
            MedusaContracts3.Admin.Orders.Changes.Request.GetQuery(
                fields: fields,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                id: id,
                status: status,
                changeType: changeType,
                and: and,
                or: or
            )
        )
    }
}
