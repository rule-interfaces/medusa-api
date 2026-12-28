public import Medusa_Contracts_4
public import Medusa_Types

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
        _ query: MedusaContracts4.Admin.Promotions.TargetRules.Batch.Request.CreateQuery,
        _ request: MedusaContracts4.Admin.Promotions.TargetRules.Batch.Request.Create
    ) async throws(Medusa.Failure) -> MedusaContracts4.Admin.Promotions.TargetRules.Batch.Reply.Create {
        try await self.contract.admin.promotions.targetRules.batch.create(id: self.id, query, request)
    }
}
