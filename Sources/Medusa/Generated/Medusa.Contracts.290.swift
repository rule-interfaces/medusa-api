public import Medusa_Types

extension Medusa.Path.Admin.ShippingOption {
    public struct Rules: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Admin.ShippingOption {
    public var rules: Medusa.Path.Admin.ShippingOption.Rules { .init(contract: contract, id: id) }
}
