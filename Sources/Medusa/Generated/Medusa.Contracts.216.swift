public import Medusa_Contracts_3
public import Medusa_Types

extension Medusa.Path.Admin.OrderEdit {
    public struct Items: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Admin.OrderEdit {
    public var items: Medusa.Path.Admin.OrderEdit.Items { .init(contract: contract, id: id) }
}

extension Medusa.Path.Admin.OrderEdit.Items {
    public func create(items: [MedusaContracts3.Admin.OrderEdits.Items.Request.Create.Items]? = nil) async throws(Medusa.Failure) -> Medusa.AdminOrderEditPreviewResponse {
        try await self.contract.admin.orderEdits.items.create(id: self.id, MedusaContracts3.Admin.OrderEdits.Items.Request.Create(items: items))
    }
}
