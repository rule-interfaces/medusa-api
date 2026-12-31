public import JSON
import Medusa_Contracts_2
public import Medusa_Types
public import Medusa_Types_2

extension Medusa.Path.Admin.OrderEdit.Items {
    public struct ItemStep: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
        package let itemId: String
    }
}

extension Medusa.Path.Admin.OrderEdit.Items {
    public func item(_ itemId: String) -> Medusa.Path.Admin.OrderEdit.Items.ItemStep { .init(contract: contract, id: id, itemId: itemId) }
}

extension Medusa.Path.Admin.OrderEdit.Items.ItemStep {
    public func update(
        quantity: Double,
        internalNote: String? = nil,
        unitPrice: Double? = nil,
        compareAtUnitPrice: Double? = nil,
        metadata: JSON? = nil
    ) async throws(Medusa.Failure) -> Medusa.AdminOrderEditPreviewResponse {
        try await self.contract.admin.orderEdits.items.item.update(
            id: self.id,
            itemId: self.itemId,
            MedusaContracts2.Admin.OrderEdits.Items.Item.Request.Update(
                quantity: quantity,
                internalNote: internalNote,
                unitPrice: unitPrice,
                compareAtUnitPrice: compareAtUnitPrice,
                metadata: metadata
            )
        )
    }
}
