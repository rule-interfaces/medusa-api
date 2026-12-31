import Medusa_Contracts_2
public import Medusa_Types
public import Medusa_Types_2

extension Medusa.Path.Admin.OrderEdit {
    public struct Item: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
        package let actionId: String
    }
}

extension Medusa.Path.Admin.OrderEdit {
    public func item(_ actionId: String) -> Medusa.Path.Admin.OrderEdit.Item { .init(contract: contract, id: id, actionId: actionId) }
}

extension Medusa.Path.Admin.OrderEdit.Item {
    public func update(
        quantity: Double? = nil,
        internalNote: String? = nil,
        unitPrice: Double? = nil,
        compareAtUnitPrice: Double? = nil
    ) async throws(Medusa.Failure) -> Medusa.AdminOrderEditPreviewResponse {
        try await self.contract.admin.orderEdits.items.update(
            id: self.id,
            actionId: self.actionId,
            MedusaContracts2.Admin.OrderEdits.Items.Request.Update(quantity: quantity, internalNote: internalNote, unitPrice: unitPrice, compareAtUnitPrice: compareAtUnitPrice)
        )
    }

    public func delete() async throws(Medusa.Failure) -> Medusa.AdminOrderEditPreviewResponse { try await self.contract.admin.orderEdits.items.delete(id: self.id, actionId: self.actionId) }
}
