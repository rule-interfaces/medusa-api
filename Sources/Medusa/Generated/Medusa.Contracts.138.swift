public import Medusa_Contracts_5
public import Medusa_Types_2

extension Medusa.Path.Admin.Translations {
    public struct Entities: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Admin.Translations {
    public var entities: Medusa.Path.Admin.Translations.Entities { .init(contract: contract) }
}

extension Medusa.Path.Admin.Translations.Entities {
    public func list(
        type: String,
        id: MedusaContracts5.Admin.Translations.Entities.Request.ListQuery.Id? = nil,
        limit: Double? = nil,
        offset: Double? = nil,
        order: String? = nil,
        withDeleted: Bool? = nil,
        fields: String? = nil
    ) async throws(Medusa.Failure) -> Medusa.AdminTranslationEntitiesResponse {
        try await self.contract.admin.translations.entities.list(
            MedusaContracts5.Admin.Translations.Entities.Request.ListQuery(type: type, id: id, limit: limit, offset: offset, order: order, withDeleted: withDeleted, fields: fields)
        )
    }
}
