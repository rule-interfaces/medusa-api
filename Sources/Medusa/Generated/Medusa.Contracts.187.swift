public import JSON
import Medusa_Contracts_2
public import Medusa_Types
public import Medusa_Types_2

extension Medusa.Path.Admin.Exchange.Inbound {
    public struct ShippingMethod: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Admin.Exchange.Inbound {
    public var shippingMethod: Medusa.Path.Admin.Exchange.Inbound.ShippingMethod { .init(contract: contract, id: id) }
}

extension Medusa.Path.Admin.Exchange.Inbound.ShippingMethod {
    public func create(
        shippingOptionId: String,
        customAmount: Double? = nil,
        description: String? = nil,
        internalNote: String? = nil,
        metadata: JSON? = nil
    ) async throws(Medusa.Failure) -> Medusa.AdminExchangeReturnResponse {
        try await self.contract.admin.exchanges.inbound.shippingMethod.create(
            id: self.id,
            MedusaContracts2.Admin.Exchanges.Inbound.ShippingMethod.Request.Create(
                shippingOptionId: shippingOptionId,
                customAmount: customAmount,
                description: description,
                internalNote: internalNote,
                metadata: metadata
            )
        )
    }
}
