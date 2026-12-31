public import Medusa_Contracts_2
public import Medusa_Types_2

extension Medusa.Path.Admin {
    public struct OrderChange: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Admin {
    public func orderChange(_ id: String) -> Medusa.Path.Admin.OrderChange { .init(contract: contract, id: id) }
}

extension Medusa.Path.Admin.OrderChange {
    public func update(
        createdAt: MedusaContracts2.Admin.OrderChanges.Request.UpdateQuery.CreatedAt? = nil,
        updatedAt: MedusaContracts2.Admin.OrderChanges.Request.UpdateQuery.UpdatedAt? = nil,
        deletedAt: MedusaContracts2.Admin.OrderChanges.Request.UpdateQuery.DeletedAt? = nil,
        id: MedusaContracts2.Admin.OrderChanges.Request.UpdateQuery.Id? = nil,
        status: MedusaContracts2.Admin.OrderChanges.Request.UpdateQuery.Status? = nil,
        changeType: MedusaContracts2.Admin.OrderChanges.Request.UpdateQuery.ChangeType? = nil,
        and: [[String: String]]? = nil,
        or: [[String: String]]? = nil,
        fields: String? = nil,
        carryOverPromotions: Bool? = nil,
        internalNote: String? = nil
    ) async throws(Medusa.Failure) -> Medusa.AdminOrderChangeResponse {
        try await self.contract.admin.orderChanges.update(
            id: self.id,
            MedusaContracts2.Admin.OrderChanges.Request.UpdateQuery(
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                id: id,
                status: status,
                changeType: changeType,
                and: and,
                or: or,
                fields: fields
            ),
            MedusaContracts2.Admin.OrderChanges.Request.Update(carryOverPromotions: carryOverPromotions, internalNote: internalNote)
        )
    }
}
