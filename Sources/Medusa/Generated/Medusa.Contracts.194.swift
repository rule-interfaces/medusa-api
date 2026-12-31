public import JSON
import Medusa_Contracts_2
public import Medusa_Types
public import Medusa_Types_2

extension Medusa.Path.Admin.Exchange.Outbound {
    public struct ShippingMethodStep: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
        package let actionId: String
    }
}

extension Medusa.Path.Admin.Exchange.Outbound {
    public func shippingMethod(_ actionId: String) -> Medusa.Path.Admin.Exchange.Outbound.ShippingMethodStep { .init(contract: contract, id: id, actionId: actionId) }
}

extension Medusa.Path.Admin.Exchange.Outbound.ShippingMethodStep {
    public func update(fields: String? = nil, customAmount: Double? = nil, internalNote: String? = nil, metadata: JSON? = nil) async throws(Medusa.Failure) -> Medusa.AdminExchangePreviewResponse {
        try await self.contract.admin.exchanges.outbound.shippingMethod.update(
            id: self.id,
            actionId: self.actionId,
            MedusaContracts2.Admin.Exchanges.Outbound.ShippingMethod.Request.UpdateQuery(fields: fields),
            MedusaContracts2.Admin.Exchanges.Outbound.ShippingMethod.Request.Update(customAmount: customAmount, internalNote: internalNote, metadata: metadata)
        )
    }

    public func delete(fields: String? = nil) async throws(Medusa.Failure) -> Medusa.AdminExchangePreviewResponse {
        try await self.contract.admin.exchanges.outbound.shippingMethod.delete(
            id: self.id,
            actionId: self.actionId,
            MedusaContracts2.Admin.Exchanges.Outbound.ShippingMethod.Request.DeleteQuery(fields: fields)
        )
    }
}
