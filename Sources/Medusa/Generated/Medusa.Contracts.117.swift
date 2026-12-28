public import Medusa_Contracts_4
public import Medusa_Types

extension Medusa.Path.Admin.Promotions {
    public struct RuleAttribute: Sendable {
        package let contract: MedusaContracts.API
        package let ruleType: String
        package let ruleAttributeId: String
    }
}

extension Medusa.Path.Admin.Promotions {
    public func ruleAttribute(_ ruleType: String, _ ruleAttributeId: String) -> Medusa.Path.Admin.Promotions.RuleAttribute {
        .init(contract: contract, ruleType: ruleType, ruleAttributeId: ruleAttributeId)
    }
}

extension Medusa.Path.Admin.Promotions.RuleAttribute {
    public func list(
        offset: Double? = nil,
        limit: Double? = nil,
        order: String? = nil,
        withDeleted: Bool? = nil,
        applicationMethodTargetType: String? = nil,
        q: String? = nil,
        value: MedusaContracts4.Admin.Promotions.RuleValueOptions.Request.ListQuery.Value? = nil,
        fields: String? = nil
    ) async throws(Medusa.Failure) -> MedusaContracts4.Admin.Promotions.RuleValueOptions.Reply.List {
        try await self.contract.admin.promotions.ruleValueOptions.list(
            ruleType: self.ruleType,
            ruleAttributeId: self.ruleAttributeId,
            MedusaContracts4.Admin.Promotions.RuleValueOptions.Request.ListQuery(
                offset: offset,
                limit: limit,
                order: order,
                withDeleted: withDeleted,
                applicationMethodTargetType: applicationMethodTargetType,
                q: q,
                value: value,
                fields: fields
            )
        )
    }
}
