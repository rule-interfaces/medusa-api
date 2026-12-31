public import JSON
import Medusa_Contracts_2
public import Medusa_Types

extension Medusa.Path.Admin.DraftOrder.Edit {
    public struct ShippingMethod: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
        package let actionId: String
    }
}

extension Medusa.Path.Admin.DraftOrder.Edit {
    public func shippingMethod(_ actionId: String) -> Medusa.Path.Admin.DraftOrder.Edit.ShippingMethod { .init(contract: contract, id: id, actionId: actionId) }
}

extension Medusa.Path.Admin.DraftOrder.Edit.ShippingMethod {
    public func update(shippingOptionId: String, customAmount: Double? = nil, description: String? = nil, internalNote: String? = nil, metadata: JSON? = nil) async throws(Medusa.Failure) {
        try await self.contract.admin.draftOrders.edit.shippingMethods.update(
            id: self.id,
            actionId: self.actionId,
            MedusaContracts2.Admin.DraftOrders.Edit.ShippingMethods.Request.Update(
                shippingOptionId: shippingOptionId,
                customAmount: customAmount,
                description: description,
                internalNote: internalNote,
                metadata: metadata
            )
        )
    }

    public func delete() async throws(Medusa.Failure) { try await self.contract.admin.draftOrders.edit.shippingMethods.delete(id: self.id, actionId: self.actionId) }
}
