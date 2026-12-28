public import Medusa_Contracts_2
public import Medusa_Types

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
    public func update(
        _ query: MedusaContracts2.Admin.Exchanges.Outbound.ShippingMethod.Request.UpdateQuery,
        _ request: MedusaContracts2.Admin.Exchanges.Outbound.ShippingMethod.Request.Update
    ) async throws(Medusa.Failure) -> Medusa.AdminExchangePreviewResponse {
        try await self.contract.admin.exchanges.outbound.shippingMethod.update(id: self.id, actionId: self.actionId, query, request)
    }

    public func delete(fields: String? = nil) async throws(Medusa.Failure) -> Medusa.AdminExchangePreviewResponse {
        try await self.contract.admin.exchanges.outbound.shippingMethod.delete(
            id: self.id,
            actionId: self.actionId,
            MedusaContracts2.Admin.Exchanges.Outbound.ShippingMethod.Request.DeleteQuery(fields: fields)
        )
    }
}
