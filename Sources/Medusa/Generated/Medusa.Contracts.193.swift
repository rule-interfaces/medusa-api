import Medusa_Contracts_2
public import Medusa_Types
public import Medusa_Types_2

extension Medusa.Path.Admin.Exchange.Outbound {
    public struct Item: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
        package let actionId: String
    }
}

extension Medusa.Path.Admin.Exchange.Outbound {
    public func item(_ actionId: String) -> Medusa.Path.Admin.Exchange.Outbound.Item { .init(contract: contract, id: id, actionId: actionId) }
}

extension Medusa.Path.Admin.Exchange.Outbound.Item {
    public func update(fields: String? = nil, quantity: Double? = nil, internalNote: String? = nil) async throws(Medusa.Failure) -> Medusa.AdminExchangePreviewResponse {
        try await self.contract.admin.exchanges.outbound.items.update(
            id: self.id,
            actionId: self.actionId,
            MedusaContracts2.Admin.Exchanges.Outbound.Items.Request.UpdateQuery(fields: fields),
            MedusaContracts2.Admin.Exchanges.Outbound.Items.Request.Update(quantity: quantity, internalNote: internalNote)
        )
    }

    public func delete(fields: String? = nil) async throws(Medusa.Failure) -> Medusa.AdminExchangePreviewResponse {
        try await self.contract.admin.exchanges.outbound.items.delete(id: self.id, actionId: self.actionId, MedusaContracts2.Admin.Exchanges.Outbound.Items.Request.DeleteQuery(fields: fields))
    }
}
