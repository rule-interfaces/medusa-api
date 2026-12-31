public import JSON
import Medusa_Contracts_2
public import Medusa_Types
public import Medusa_Types_2

extension Medusa.Path.Admin.Exchange.Inbound {
    public struct Item: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
        package let actionId: String
    }
}

extension Medusa.Path.Admin.Exchange.Inbound {
    public func item(_ actionId: String) -> Medusa.Path.Admin.Exchange.Inbound.Item { .init(contract: contract, id: id, actionId: actionId) }
}

extension Medusa.Path.Admin.Exchange.Inbound.Item {
    public func update(quantity: Double? = nil, internalNote: String? = nil, reasonId: String? = nil, metadata: JSON? = nil) async throws(Medusa.Failure) -> Medusa.AdminExchangeReturnResponse {
        try await self.contract.admin.exchanges.inbound.items.update(
            id: self.id,
            actionId: self.actionId,
            MedusaContracts2.Admin.Exchanges.Inbound.Items.Request.Update(quantity: quantity, internalNote: internalNote, reasonId: reasonId, metadata: metadata)
        )
    }

    public func delete(fields: String? = nil) async throws(Medusa.Failure) -> Medusa.AdminExchangeReturnResponse {
        try await self.contract.admin.exchanges.inbound.items.delete(id: self.id, actionId: self.actionId, MedusaContracts2.Admin.Exchanges.Inbound.Items.Request.DeleteQuery(fields: fields))
    }
}
