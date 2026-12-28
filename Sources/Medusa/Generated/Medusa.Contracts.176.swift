public import Medusa_Types

extension Medusa.Path.Admin.DraftOrder.Edit.Items {
    public struct Item: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Admin.DraftOrder.Edit.Items {
    public var item: Medusa.Path.Admin.DraftOrder.Edit.Items.Item { .init(contract: contract, id: id) }
}
