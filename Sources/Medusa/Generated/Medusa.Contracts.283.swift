public import Medusa_Contracts_4

extension Medusa.Path.Admin.Return {
    public struct ReceiveItem: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
        package let actionId: String
    }
}

extension Medusa.Path.Admin.Return {
    public func receiveItem(_ actionId: String) -> Medusa.Path.Admin.Return.ReceiveItem { .init(contract: contract, id: id, actionId: actionId) }
}

extension Medusa.Path.Admin.Return.ReceiveItem {
    public func update(fields: String? = nil, quantity: Double? = nil, internalNote: String? = nil) async throws(Medusa.Failure) -> Medusa.AdminReturnPreviewResponse {
        try await self.contract.admin.returns.receiveItems.update(
            id: self.id,
            actionId: self.actionId,
            MedusaContracts4.Admin.Returns.ReceiveItems.Request.UpdateQuery(fields: fields),
            MedusaContracts4.Admin.Returns.ReceiveItems.Request.Update(quantity: quantity, internalNote: internalNote)
        )
    }

    public func delete(
        fields: String? = nil,
        id: MedusaContracts4.Admin.Returns.ReceiveItems.Request.DeleteQuery.Id? = nil,
        orderId: MedusaContracts4.Admin.Returns.ReceiveItems.Request.DeleteQuery.OrderId? = nil,
        status: MedusaContracts4.Admin.Returns.ReceiveItems.Request.DeleteQuery.Status? = nil,
        updatedAt: MedusaContracts4.Admin.Returns.ReceiveItems.Request.DeleteQuery.UpdatedAt? = nil,
        limit: Double? = nil,
        offset: Double? = nil,
        order: String? = nil,
        withDeleted: Bool? = nil,
        createdAt: MedusaContracts4.Admin.Returns.ReceiveItems.Request.DeleteQuery.CreatedAt? = nil
    ) async throws(Medusa.Failure) -> Medusa.AdminReturnPreviewResponse {
        try await self.contract.admin.returns.receiveItems.delete(
            id: self.id,
            actionId: self.actionId,
            MedusaContracts4.Admin.Returns.ReceiveItems.Request.DeleteQuery(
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
