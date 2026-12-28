public import Medusa_Types

extension Medusa.Path.Admin.Promotions {
    public struct RuleAttributeOptions: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Admin.Promotions {
    public var ruleAttributeOptions: Medusa.Path.Admin.Promotions.RuleAttributeOptions { .init(contract: contract) }
}

extension Medusa.Path.Admin.Promotions {
    public struct RuleValueOptions: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Admin.Promotions {
    public var ruleValueOptions: Medusa.Path.Admin.Promotions.RuleValueOptions { .init(contract: contract) }
}
