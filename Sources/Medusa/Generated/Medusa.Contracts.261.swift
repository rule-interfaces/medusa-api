public import JSON
public import Medusa_Contracts_4
public import Medusa_Types_2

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
        campaignId: String,
        fields: String? = nil,
        code: String? = nil,
        isAutomatic: Bool? = nil,
        type: MedusaContracts4.Admin.Promotions.Request.Update.TypeValue? = nil,
        applicationMethod: MedusaContracts4.Admin.Promotions.Request.Update.ApplicationMethod? = nil,
        additionalData: JSON? = nil
    ) async throws(Medusa.Failure) -> Medusa.AdminPromotionResponse {
        try await self.contract.admin.promotions.update(
            id: self.id,
            MedusaContracts4.Admin.Promotions.Request.UpdateQuery(fields: fields),
            MedusaContracts4.Admin.Promotions.Request.Update(
                campaignId: campaignId,
                code: code,
                isAutomatic: isAutomatic,
                type: type,
                applicationMethod: applicationMethod,
                additionalData: additionalData
            )
        )
    }

    public func delete() async throws(Medusa.Failure) -> MedusaContracts4.Admin.Promotions.Reply.Delete { try await self.contract.admin.promotions.delete(id: self.id) }
}
