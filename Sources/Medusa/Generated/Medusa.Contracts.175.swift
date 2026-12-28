public import Medusa_Contracts_2
public import Medusa_Types

extension Medusa.Path.Admin.DraftOrder.Edit {
    public struct Items: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Admin.DraftOrder.Edit {
    public var items: Medusa.Path.Admin.DraftOrder.Edit.Items { .init(contract: contract, id: id) }
}

extension Medusa.Path.Admin.DraftOrder.Edit.Items {
    public func create(items: [MedusaContracts2.Admin.DraftOrders.Edit.Items.Request.Create.Items]? = nil) async throws(Medusa.Failure) {
        try await self.contract.admin.draftOrders.edit.items.create(id: self.id, MedusaContracts2.Admin.DraftOrders.Edit.Items.Request.Create(items: items))
    }
}
