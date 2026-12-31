public import JSON
public import Medusa_Contracts_4

extension Medusa.Path.Admin.Return {
    public struct RequestItem: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
        package let actionId: String
    }
}

extension Medusa.Path.Admin.Return {
    public func requestItem(_ actionId: String) -> Medusa.Path.Admin.Return.RequestItem { .init(contract: contract, id: id, actionId: actionId) }
}

extension Medusa.Path.Admin.Return.RequestItem {
    public func update(
        fields: String? = nil,
        quantity: Double? = nil,
        internalNote: String? = nil,
        reasonId: String? = nil,
        metadata: JSON? = nil
    ) async throws(Medusa.Failure) -> Medusa.AdminReturnPreviewResponse {
        try await self.contract.admin.returns.requestItems.update(
            id: self.id,
            actionId: self.actionId,
            MedusaContracts4.Admin.Returns.RequestItems.Request.UpdateQuery(fields: fields),
            MedusaContracts4.Admin.Returns.RequestItems.Request.Update(quantity: quantity, internalNote: internalNote, reasonId: reasonId, metadata: metadata)
        )
    }

    public func delete(
        fields: String? = nil,
        id: MedusaContracts4.Admin.Returns.RequestItems.Request.DeleteQuery.Id? = nil,
        orderId: MedusaContracts4.Admin.Returns.RequestItems.Request.DeleteQuery.OrderId? = nil,
        status: MedusaContracts4.Admin.Returns.RequestItems.Request.DeleteQuery.Status? = nil,
        updatedAt: MedusaContracts4.Admin.Returns.RequestItems.Request.DeleteQuery.UpdatedAt? = nil,
        limit: Double? = nil,
        offset: Double? = nil,
        order: String? = nil,
        withDeleted: Bool? = nil,
        createdAt: MedusaContracts4.Admin.Returns.RequestItems.Request.DeleteQuery.CreatedAt? = nil
    ) async throws(Medusa.Failure) -> Medusa.AdminReturnPreviewResponse {
        try await self.contract.admin.returns.requestItems.delete(
            id: self.id,
            actionId: self.actionId,
            MedusaContracts4.Admin.Returns.RequestItems.Request.DeleteQuery(
                fields: fields,
                id: id,
                orderId: orderId,
                status: status,
                updatedAt: updatedAt,
                limit: limit,
                offset: offset,
                order: order,
                withDeleted: withDeleted,
                createdAt: createdAt
            )
        )
    }
}
