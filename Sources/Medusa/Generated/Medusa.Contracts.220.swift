public import JSON
import Medusa_Contracts_2
public import Medusa_Types
public import Medusa_Types_2

extension Medusa.Path.Admin.OrderEdit {
    public struct ShippingMethodStep: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
        package let actionId: String
    }
}

extension Medusa.Path.Admin.OrderEdit {
    public func shippingMethod(_ actionId: String) -> Medusa.Path.Admin.OrderEdit.ShippingMethodStep { .init(contract: contract, id: id, actionId: actionId) }
}

extension Medusa.Path.Admin.OrderEdit.ShippingMethodStep {
    public func update(customAmount: Double? = nil, internalNote: String? = nil, metadata: JSON? = nil) async throws(Medusa.Failure) -> Medusa.AdminOrderEditPreviewResponse {
        try await self.contract.admin.orderEdits.shippingMethod.update(
            id: self.id,
            actionId: self.actionId,
            MedusaContracts2.Admin.OrderEdits.ShippingMethod.Request.Update(customAmount: customAmount, internalNote: internalNote, metadata: metadata)
        )
    }

    public func delete() async throws(Medusa.Failure) -> Medusa.AdminOrderEditPreviewResponse { try await self.contract.admin.orderEdits.shippingMethod.delete(id: self.id, actionId: self.actionId) }
}
