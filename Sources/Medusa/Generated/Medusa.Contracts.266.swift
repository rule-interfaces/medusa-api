public import Medusa_Types

extension Medusa.Path.Admin.Promotion {
    public struct TargetRules: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Admin.Promotion {
    public var targetRules: Medusa.Path.Admin.Promotion.TargetRules { .init(contract: contract, id: id) }
}
