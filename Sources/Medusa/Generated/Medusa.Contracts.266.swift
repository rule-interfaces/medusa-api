public import Medusa_Contracts_4
public import Medusa_Types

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
        _ query: MedusaContracts4.Admin.Promotions.Rules.Batch.Request.CreateQuery,
        _ request: MedusaContracts4.Admin.Promotions.Rules.Batch.Request.Create
    ) async throws(Medusa.Failure) -> MedusaContracts4.Admin.Promotions.Rules.Batch.Reply.Create {
        try await self.contract.admin.promotions.rules.batch.create(id: self.id, query, request)
    }
}
