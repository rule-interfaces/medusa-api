public import Medusa_Contracts_4
public import Medusa_Types_1

extension Medusa.Path.Admin.Promotion.Rules {
    public struct Batch: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Admin.Promotion.Rules {
    public var batch: Medusa.Path.Admin.Promotion.Rules.Batch { .init(contract: contract, id: id) }
}

extension Medusa.Path.Admin.Promotion.Rules.Batch {
    public func create(
        promotionType: MedusaContracts4.Admin.Promotions.Rules.Batch.Request.CreateQuery.PromotionType? = nil,
        applicationMethodType: MedusaContracts4.Admin.Promotions.Rules.Batch.Request.CreateQuery.ApplicationMethodType? = nil,
        applicationMethodTargetType: MedusaContracts4.Admin.Promotions.Rules.Batch.Request.CreateQuery.ApplicationMethodTargetType? = nil,
        create: [Medusa.AdminCreatePromotionRule]? = nil,
        update: [Medusa.AdminUpdatePromotionRule]? = nil,
        delete: [String]? = nil
    ) async throws(Medusa.Failure) -> MedusaContracts4.Admin.Promotions.Rules.Batch.Reply.Create {
        try await self.contract.admin.promotions.rules.batch.create(
            id: self.id,
            MedusaContracts4.Admin.Promotions.Rules.Batch.Request.CreateQuery(
                promotionType: promotionType,
                applicationMethodType: applicationMethodType,
                applicationMethodTargetType: applicationMethodTargetType
            ),
            MedusaContracts4.Admin.Promotions.Rules.Batch.Request.Create(create: create, update: update, delete: delete)
        )
    }
}
