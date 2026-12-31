public import JSON
import Medusa_Contracts_2
public import Medusa_Types

extension Medusa.Path.Admin.DraftOrder.Edit.Items {
    public struct ItemStep: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
        package let itemId: String
    }
}

extension Medusa.Path.Admin.DraftOrder.Edit.Items {
    public func item(_ itemId: String) -> Medusa.Path.Admin.DraftOrder.Edit.Items.ItemStep { .init(contract: contract, id: id, itemId: itemId) }
}

extension Medusa.Path.Admin.DraftOrder.Edit.Items.ItemStep {
    public func update(quantity: Double, unitPrice: Double? = nil, compareAtUnitPrice: Double? = nil, internalNote: String? = nil, metadata: JSON? = nil) async throws(Medusa.Failure) {
        try await self.contract.admin.draftOrders.edit.items.item.update(
            id: self.id,
            itemId: self.itemId,
            MedusaContracts2.Admin.DraftOrders.Edit.Items.Item.Request.Update(
                quantity: quantity,
                unitPrice: unitPrice,
                compareAtUnitPrice: compareAtUnitPrice,
                internalNote: internalNote,
                metadata: metadata
            )
        )
    }
}
