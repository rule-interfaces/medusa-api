import Medusa_Contracts_2
public import Medusa_Types

extension Medusa.Path.Admin.DraftOrder.Edit {
    public struct Item: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
        package let actionId: String
    }
}

extension Medusa.Path.Admin.DraftOrder.Edit {
    public func item(_ actionId: String) -> Medusa.Path.Admin.DraftOrder.Edit.Item { .init(contract: contract, id: id, actionId: actionId) }
}

extension Medusa.Path.Admin.DraftOrder.Edit.Item {
    public func update(quantity: Double, unitPrice: Double? = nil, compareAtUnitPrice: Double? = nil, internalNote: String? = nil) async throws(Medusa.Failure) {
        try await self.contract.admin.draftOrders.edit.items.update(
            id: self.id,
            actionId: self.actionId,
            MedusaContracts2.Admin.DraftOrders.Edit.Items.Request.Update(quantity: quantity, unitPrice: unitPrice, compareAtUnitPrice: compareAtUnitPrice, internalNote: internalNote)
        )
    }

    public func delete() async throws(Medusa.Failure) { try await self.contract.admin.draftOrders.edit.items.delete(id: self.id, actionId: self.actionId) }
}
