public import Medusa_Types

extension Medusa.Path.Admin.DraftOrder.Edit.ShippingMethods {
    public struct Method: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Admin.DraftOrder.Edit.ShippingMethods {
    public var method: Medusa.Path.Admin.DraftOrder.Edit.ShippingMethods.Method { .init(contract: contract, id: id) }
}
