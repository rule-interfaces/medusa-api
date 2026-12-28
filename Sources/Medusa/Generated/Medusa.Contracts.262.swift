public import Medusa_Contracts_4
public import Medusa_Types

extension Medusa.Path.Admin {
    public struct Promotion: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Admin {
    public func promotion(_ id: String) -> Medusa.Path.Admin.Promotion { .init(contract: contract, id: id) }
}

extension Medusa.Path.Admin.Promotion {
    public func get(fields: String? = nil) async throws(Medusa.Failure) -> Medusa.AdminPromotionResponse {
        try await self.contract.admin.promotions.get(id: self.id, MedusaContracts4.Admin.Promotions.Request.GetIdQuery(fields: fields))
    }

    public func update(
        _ query: MedusaContracts4.Admin.Promotions.Request.UpdateQuery,
        _ request: MedusaContracts4.Admin.Promotions.Request.Update
    ) async throws(Medusa.Failure) -> Medusa.AdminPromotionResponse {
        try await self.contract.admin.promotions.update(id: self.id, query, request)
    }

    public func delete() async throws(Medusa.Failure) -> MedusaContracts4.Admin.Promotions.Reply.Delete { try await self.contract.admin.promotions.delete(id: self.id) }
}
