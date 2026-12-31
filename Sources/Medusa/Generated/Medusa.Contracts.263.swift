public import Medusa_Contracts_4
public import Medusa_Types_1

extension Medusa.Path.Admin.Promotion.BuyRules {
    public struct Batch: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Admin.Promotion.BuyRules {
    public var batch: Medusa.Path.Admin.Promotion.BuyRules.Batch { .init(contract: contract, id: id) }
}

extension Medusa.Path.Admin.Promotion.BuyRules.Batch {
    public func create(
        promotionType: MedusaContracts4.Admin.Promotions.BuyRules.Batch.Request.CreateQuery.PromotionType? = nil,
        applicationMethodType: MedusaContracts4.Admin.Promotions.BuyRules.Batch.Request.CreateQuery.ApplicationMethodType? = nil,
        applicationMethodTargetType: MedusaContracts4.Admin.Promotions.BuyRules.Batch.Request.CreateQuery.ApplicationMethodTargetType? = nil,
        create: [Medusa.AdminCreatePromotionRule]? = nil,
        update: [Medusa.AdminUpdatePromotionRule]? = nil,
        delete: [String]? = nil
    ) async throws(Medusa.Failure) -> MedusaContracts4.Admin.Promotions.BuyRules.Batch.Reply.Create {
        try await self.contract.admin.promotions.buyRules.batch.create(
            id: self.id,
            MedusaContracts4.Admin.Promotions.BuyRules.Batch.Request.CreateQuery(
                promotionType: promotionType,
                applicationMethodType: applicationMethodType,
                applicationMethodTargetType: applicationMethodTargetType
            ),
            MedusaContracts4.Admin.Promotions.BuyRules.Batch.Request.Create(create: create, update: update, delete: delete)
        )
    }
}
