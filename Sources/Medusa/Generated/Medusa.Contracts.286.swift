public import Medusa_Contracts_4
public import Medusa_Types

extension Medusa.Path.Admin.Return {
    public struct ShippingMethodStep: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
        package let actionId: String
    }
}

extension Medusa.Path.Admin.Return {
    public func shippingMethod(_ actionId: String) -> Medusa.Path.Admin.Return.ShippingMethodStep { .init(contract: contract, id: id, actionId: actionId) }
}

extension Medusa.Path.Admin.Return.ShippingMethodStep {
    public func update(
        _ query: MedusaContracts4.Admin.Returns.ShippingMethod.Request.UpdateQuery,
        _ request: MedusaContracts4.Admin.Returns.ShippingMethod.Request.Update
    ) async throws(Medusa.Failure) -> Medusa.AdminReturnPreviewResponse {
        try await self.contract.admin.returns.shippingMethod.update(id: self.id, actionId: self.actionId, query, request)
    }

    public func delete(
        fields: String? = nil,
        id: MedusaContracts4.Admin.Returns.ShippingMethod.Request.DeleteQuery.Id? = nil,
        orderId: MedusaContracts4.Admin.Returns.ShippingMethod.Request.DeleteQuery.OrderId? = nil,
        status: MedusaContracts4.Admin.Returns.ShippingMethod.Request.DeleteQuery.Status? = nil,
        updatedAt: MedusaContracts4.Admin.Returns.ShippingMethod.Request.DeleteQuery.UpdatedAt? = nil,
        limit: Double? = nil,
        offset: Double? = nil,
        order: String? = nil,
        withDeleted: Bool? = nil,
        createdAt: MedusaContracts4.Admin.Returns.ShippingMethod.Request.DeleteQuery.CreatedAt? = nil
    ) async throws(Medusa.Failure) -> Medusa.AdminReturnPreviewResponse {
        try await self.contract.admin.returns.shippingMethod.delete(
            id: self.id,
            actionId: self.actionId,
            MedusaContracts4.Admin.Returns.ShippingMethod.Request.DeleteQuery(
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
