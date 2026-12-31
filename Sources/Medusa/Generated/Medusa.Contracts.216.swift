public import Medusa_Types

extension Medusa.Path.Admin.OrderEdit.Items {
    public struct Item: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Admin.OrderEdit.Items {
    public var item: Medusa.Path.Admin.OrderEdit.Items.Item { .init(contract: contract, id: id) }
}
