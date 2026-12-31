public import JSON
public import Medusa_Contracts_4
public import Medusa_Types_2

extension Medusa.Path.Admin {
    public struct ReturnReasons: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Admin {
    public var returnReasons: Medusa.Path.Admin.ReturnReasons { .init(contract: contract) }
}

extension Medusa.Path.Admin.ReturnReasons {
    public func list(
        fields: String? = nil,
        offset: Double? = nil,
        limit: Double? = nil,
        order: String? = nil,
        q: String? = nil,
        id: MedusaContracts4.Admin.ReturnReasons.Request.ListQuery.Id? = nil,
        value: MedusaContracts4.Admin.ReturnReasons.Request.ListQuery.Value? = nil,
        label: MedusaContracts4.Admin.ReturnReasons.Request.ListQuery.Label? = nil,
        description: MedusaContracts4.Admin.ReturnReasons.Request.ListQuery.Description? = nil,
        parentReturnReasonId: MedusaContracts4.Admin.ReturnReasons.Request.ListQuery.ParentReturnReasonId? = nil,
        createdAt: MedusaContracts4.Admin.ReturnReasons.Request.ListQuery.CreatedAt? = nil,
        updatedAt: MedusaContracts4.Admin.ReturnReasons.Request.ListQuery.UpdatedAt? = nil,
        deletedAt: MedusaContracts4.Admin.ReturnReasons.Request.ListQuery.DeletedAt? = nil,
        and: [[String: String]]? = nil,
        or: [[String: String]]? = nil,
        withDeleted: Bool? = nil
    ) async throws(Medusa.Failure) -> Medusa.AdminReturnReasonListResponse {
        try await self.contract.admin.returnReasons.list(
            MedusaContracts4.Admin.ReturnReasons.Request.ListQuery(
                fields: fields,
                offset: offset,
                limit: limit,
                order: order,
                q: q,
                id: id,
                value: value,
                label: label,
                description: description,
                parentReturnReasonId: parentReturnReasonId,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                and: and,
                or: or,
                withDeleted: withDeleted
            )
        )
    }

    public func create(
        value: String,
        label: String,
        fields: String? = nil,
        description: String? = nil,
        parentReturnReasonId: String? = nil,
        metadata: JSON? = nil
    ) async throws(Medusa.Failure) -> Medusa.AdminReturnReasonResponse {
        try await self.contract.admin.returnReasons.create(
            MedusaContracts4.Admin.ReturnReasons.Request.CreateQuery(fields: fields),
            MedusaContracts4.Admin.ReturnReasons.Request.Create(value: value, label: label, description: description, parentReturnReasonId: parentReturnReasonId, metadata: metadata)
        )
    }
}
