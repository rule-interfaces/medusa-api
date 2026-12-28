public import Medusa_Types

extension Medusa.Path.Admin.Promotion {
    public struct BuyRules: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Admin.Promotion {
    public var buyRules: Medusa.Path.Admin.Promotion.BuyRules { .init(contract: contract, id: id) }
}
