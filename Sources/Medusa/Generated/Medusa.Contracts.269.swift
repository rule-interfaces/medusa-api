public import Medusa_Contracts_4
public import Medusa_Types

extension Medusa.Path.Admin {
    public struct PromotionRules: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
        package let ruleType: String
    }
}

extension Medusa.Path.Admin {
    public func promotionRules(_ id: String, _ ruleType: String) -> Medusa.Path.Admin.PromotionRules { .init(contract: contract, id: id, ruleType: ruleType) }
}

extension Medusa.Path.Admin.PromotionRules {
    public func get(
        fields: String? = nil,
        promotionType: MedusaContracts4.Admin.Promotions.Request.GetIdRuleTypeQuery.PromotionType? = nil,
        applicationMethodType: MedusaContracts4.Admin.Promotions.Request.GetIdRuleTypeQuery.ApplicationMethodType? = nil,
        applicationMethodTargetType: MedusaContracts4.Admin.Promotions.Request.GetIdRuleTypeQuery.ApplicationMethodTargetType? = nil
    ) async throws(Medusa.Failure) -> MedusaContracts4.Admin.Promotions.Reply.GetIdRuleType {
        try await self.contract.admin.promotions.get(
            id: self.id,
            ruleType: self.ruleType,
            MedusaContracts4.Admin.Promotions.Request.GetIdRuleTypeQuery(
                fields: fields,
                promotionType: promotionType,
                applicationMethodType: applicationMethodType,
                applicationMethodTargetType: applicationMethodTargetType
            )
        )
    }
}
