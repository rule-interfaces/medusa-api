public import Medusa_Contracts_4
public import Medusa_Types_1

extension Medusa.Path.Admin.Promotion.TargetRules {
    public struct Batch: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Admin.Promotion.TargetRules {
    public var batch: Medusa.Path.Admin.Promotion.TargetRules.Batch { .init(contract: contract, id: id) }
}

extension Medusa.Path.Admin.Promotion.TargetRules.Batch {
    public func create(
        promotionType: MedusaContracts4.Admin.Promotions.TargetRules.Batch.Request.CreateQuery.PromotionType? = nil,
        applicationMethodType: MedusaContracts4.Admin.Promotions.TargetRules.Batch.Request.CreateQuery.ApplicationMethodType? = nil,
        applicationMethodTargetType: MedusaContracts4.Admin.Promotions.TargetRules.Batch.Request.CreateQuery.ApplicationMethodTargetType? = nil,
        create: [Medusa.AdminCreatePromotionRule]? = nil,
        update: [Medusa.AdminUpdatePromotionRule]? = nil,
        delete: [String]? = nil
    ) async throws(Medusa.Failure) -> MedusaContracts4.Admin.Promotions.TargetRules.Batch.Reply.Create {
        try await self.contract.admin.promotions.targetRules.batch.create(
            id: self.id,
            MedusaContracts4.Admin.Promotions.TargetRules.Batch.Request.CreateQuery(
                promotionType: promotionType,
                applicationMethodType: applicationMethodType,
                applicationMethodTargetType: applicationMethodTargetType
            ),
            MedusaContracts4.Admin.Promotions.TargetRules.Batch.Request.Create(create: create, update: update, delete: delete)
        )
    }
}
