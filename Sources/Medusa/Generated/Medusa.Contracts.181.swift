import Medusa_Contracts_2
public import Medusa_Types

extension Medusa.Path.Admin.DraftOrder.Edit.ShippingMethods {
    public struct MethodStep: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
        package let methodId: String
    }
}

extension Medusa.Path.Admin.DraftOrder.Edit.ShippingMethods {
    public func method(_ methodId: String) -> Medusa.Path.Admin.DraftOrder.Edit.ShippingMethods.MethodStep { .init(contract: contract, id: id, methodId: methodId) }
}

extension Medusa.Path.Admin.DraftOrder.Edit.ShippingMethods.MethodStep {
    public func update(shippingOptionId: String? = nil, customAmount: Double? = nil, internalNote: String? = nil) async throws(Medusa.Failure) {
        try await self.contract.admin.draftOrders.edit.shippingMethods.method.update(
            id: self.id,
            methodId: self.methodId,
            MedusaContracts2.Admin.DraftOrders.Edit.ShippingMethods.Method.Request.Update(shippingOptionId: shippingOptionId, customAmount: customAmount, internalNote: internalNote)
        )
    }

    public func delete() async throws(Medusa.Failure) { try await self.contract.admin.draftOrders.edit.shippingMethods.method.delete(id: self.id, methodId: self.methodId) }
}
