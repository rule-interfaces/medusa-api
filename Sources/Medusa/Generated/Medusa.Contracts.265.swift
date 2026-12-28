public import Medusa_Types

extension Medusa.Path.Admin.Promotion {
    public struct Rules: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Admin.Promotion {
    public var rules: Medusa.Path.Admin.Promotion.Rules { .init(contract: contract, id: id) }
}
