public import JSON
import Medusa_Contracts_2
public import Medusa_Types
public import Medusa_Types_2

extension Medusa.Path.Admin.Exchange.Outbound {
    public struct ShippingMethod: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Admin.Exchange.Outbound {
    public var shippingMethod: Medusa.Path.Admin.Exchange.Outbound.ShippingMethod { .init(contract: contract, id: id) }
}

extension Medusa.Path.Admin.Exchange.Outbound.ShippingMethod {
    public func create(
        shippingOptionId: String,
        fields: String? = nil,
        customAmount: Double? = nil,
        description: String? = nil,
        internalNote: String? = nil,
        metadata: JSON? = nil
    ) async throws(Medusa.Failure) -> Medusa.AdminExchangePreviewResponse {
        try await self.contract.admin.exchanges.outbound.shippingMethod.create(
            id: self.id,
            MedusaContracts2.Admin.Exchanges.Outbound.ShippingMethod.Request.CreateQuery(fields: fields),
            MedusaContracts2.Admin.Exchanges.Outbound.ShippingMethod.Request.Create(
                shippingOptionId: shippingOptionId,
                customAmount: customAmount,
                description: description,
                internalNote: internalNote,
                metadata: metadata
            )
        )
    }
}
