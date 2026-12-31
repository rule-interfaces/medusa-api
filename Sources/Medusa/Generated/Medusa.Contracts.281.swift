public import JSON
import Medusa_Contracts_4
public import Medusa_Types

extension Medusa.Path.Admin.Return {
    public struct ShippingMethod: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Admin.Return {
    public var shippingMethod: Medusa.Path.Admin.Return.ShippingMethod { .init(contract: contract, id: id) }
}

extension Medusa.Path.Admin.Return.ShippingMethod {
    public func create(
        shippingOptionId: String,
        fields: String? = nil,
        customAmount: Double? = nil,
        description: String? = nil,
        internalNote: String? = nil,
        metadata: JSON? = nil
    ) async throws(Medusa.Failure) -> Medusa.AdminReturnPreviewResponse {
        try await self.contract.admin.returns.shippingMethod.create(
            id: self.id,
            MedusaContracts4.Admin.Returns.ShippingMethod.Request.CreateQuery(fields: fields),
            MedusaContracts4.Admin.Returns.ShippingMethod.Request.Create(
                shippingOptionId: shippingOptionId,
                customAmount: customAmount,
                description: description,
                internalNote: internalNote,
                metadata: metadata
            )
        )
    }
}
