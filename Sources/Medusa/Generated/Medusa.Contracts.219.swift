public import JSON
import Medusa_Contracts_3
public import Medusa_Types

extension Medusa.Path.Admin.OrderEdit {
    public struct ShippingMethod: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Admin.OrderEdit {
    public var shippingMethod: Medusa.Path.Admin.OrderEdit.ShippingMethod { .init(contract: contract, id: id) }
}

extension Medusa.Path.Admin.OrderEdit.ShippingMethod {
    public func create(
        shippingOptionId: String,
        customAmount: Double? = nil,
        description: String? = nil,
        internalNote: String? = nil,
        metadata: JSON? = nil
    ) async throws(Medusa.Failure) -> Medusa.AdminOrderEditPreviewResponse {
        try await self.contract.admin.orderEdits.shippingMethod.create(
            id: self.id,
            MedusaContracts3.Admin.OrderEdits.ShippingMethod.Request.Create(
                shippingOptionId: shippingOptionId,
                customAmount: customAmount,
                description: description,
                internalNote: internalNote,
                metadata: metadata
            )
        )
    }
}
