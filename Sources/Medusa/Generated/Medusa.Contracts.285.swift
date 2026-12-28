public import Medusa_Contracts_4
public import Medusa_Types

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
        _ query: MedusaContracts4.Admin.Returns.RequestItems.Request.UpdateQuery,
        _ request: MedusaContracts4.Admin.Returns.RequestItems.Request.Update
    ) async throws(Medusa.Failure) -> Medusa.AdminReturnPreviewResponse {
        try await self.contract.admin.returns.requestItems.update(id: self.id, actionId: self.actionId, query, request)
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
