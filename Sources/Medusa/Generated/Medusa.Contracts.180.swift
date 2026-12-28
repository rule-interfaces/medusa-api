public import JSON
import Medusa_Contracts_2
public import Medusa_Types

extension Medusa.Path.Admin.DraftOrder.Edit {
    public struct ShippingMethods: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Admin.DraftOrder.Edit {
    public var shippingMethods: Medusa.Path.Admin.DraftOrder.Edit.ShippingMethods { .init(contract: contract, id: id) }
}

extension Medusa.Path.Admin.DraftOrder.Edit.ShippingMethods {
    public func create(shippingOptionId: String, customAmount: Double? = nil, description: String? = nil, internalNote: String? = nil, metadata: JSON? = nil) async throws(Medusa.Failure) {
        try await self.contract.admin.draftOrders.edit.shippingMethods.create(
            id: self.id,
            MedusaContracts2.Admin.DraftOrders.Edit.ShippingMethods.Request.Create(
                shippingOptionId: shippingOptionId,
                customAmount: customAmount,
                description: description,
                internalNote: internalNote,
                metadata: metadata
            )
        )
    }
}
