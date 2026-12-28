public import Medusa_Contracts_4
public import Medusa_Types

extension Medusa.Path.Admin.Promotions {
    public struct RuleAttributeOption: Sendable {
        package let contract: MedusaContracts.API
        package let ruleType: String
    }
}

extension Medusa.Path.Admin.Promotions {
    public func ruleAttributeOption(_ ruleType: String) -> Medusa.Path.Admin.Promotions.RuleAttributeOption { .init(contract: contract, ruleType: ruleType) }
}

extension Medusa.Path.Admin.Promotions.RuleAttributeOption {
    public func get(
        promotionType: MedusaContracts4.Admin.Promotions.RuleAttributeOptions.Request.GetQuery.PromotionType? = nil,
        applicationMethodType: MedusaContracts4.Admin.Promotions.RuleAttributeOptions.Request.GetQuery.ApplicationMethodType? = nil,
        applicationMethodTargetType: MedusaContracts4.Admin.Promotions.RuleAttributeOptions.Request.GetQuery.ApplicationMethodTargetType? = nil
    ) async throws(Medusa.Failure) -> MedusaContracts4.Admin.Promotions.RuleAttributeOptions.Reply.Get {
        try await self.contract.admin.promotions.ruleAttributeOptions.get(
            ruleType: self.ruleType,
            MedusaContracts4.Admin.Promotions.RuleAttributeOptions.Request.GetQuery(
                promotionType: promotionType,
                applicationMethodType: applicationMethodType,
                applicationMethodTargetType: applicationMethodTargetType
            )
        )
    }
}
