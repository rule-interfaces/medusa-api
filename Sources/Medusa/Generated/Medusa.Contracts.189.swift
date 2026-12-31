public import JSON
import Medusa_Contracts_2
public import Medusa_Types
public import Medusa_Types_2

extension Medusa.Path.Admin.Exchange.Inbound {
    public struct ShippingMethodStep: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
        package let actionId: String
    }
}

extension Medusa.Path.Admin.Exchange.Inbound {
    public func shippingMethod(_ actionId: String) -> Medusa.Path.Admin.Exchange.Inbound.ShippingMethodStep { .init(contract: contract, id: id, actionId: actionId) }
}

extension Medusa.Path.Admin.Exchange.Inbound.ShippingMethodStep {
    public func update(fields: String? = nil, customAmount: Double? = nil, internalNote: String? = nil, metadata: JSON? = nil) async throws(Medusa.Failure) -> Medusa.AdminExchangePreviewResponse {
        try await self.contract.admin.exchanges.inbound.shippingMethod.update(
            id: self.id,
            actionId: self.actionId,
            MedusaContracts2.Admin.Exchanges.Inbound.ShippingMethod.Request.UpdateQuery(fields: fields),
            MedusaContracts2.Admin.Exchanges.Inbound.ShippingMethod.Request.Update(customAmount: customAmount, internalNote: internalNote, metadata: metadata)
        )
    }

    public func delete(fields: String? = nil) async throws(Medusa.Failure) -> Medusa.AdminExchangeReturnResponse {
        try await self.contract.admin.exchanges.inbound.shippingMethod.delete(
            id: self.id,
            actionId: self.actionId,
            MedusaContracts2.Admin.Exchanges.Inbound.ShippingMethod.Request.DeleteQuery(fields: fields)
        )
    }
}
