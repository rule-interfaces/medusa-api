public import Medusa_Contracts_2
public import Medusa_Types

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
    public func update(
        _ query: MedusaContracts2.Admin.Exchanges.Outbound.Items.Request.UpdateQuery,
        _ request: MedusaContracts2.Admin.Exchanges.Outbound.Items.Request.Update
    ) async throws(Medusa.Failure) -> Medusa.AdminExchangePreviewResponse {
        try await self.contract.admin.exchanges.outbound.items.update(id: self.id, actionId: self.actionId, query, request)
    }

    public func delete(fields: String? = nil) async throws(Medusa.Failure) -> Medusa.AdminExchangePreviewResponse {
        try await self.contract.admin.exchanges.outbound.items.delete(id: self.id, actionId: self.actionId, MedusaContracts2.Admin.Exchanges.Outbound.Items.Request.DeleteQuery(fields: fields))
    }
}
