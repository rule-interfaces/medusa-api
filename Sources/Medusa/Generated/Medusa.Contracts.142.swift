public import Medusa_Contracts_5
public import Medusa_Types
public import Medusa_Types_1

extension Medusa.Path.Admin.Translations {
    public struct Statistics: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Admin.Translations {
    public var statistics: Medusa.Path.Admin.Translations.Statistics { .init(contract: contract) }
}

extension Medusa.Path.Admin.Translations.Statistics {
    public func get(
        locales: MedusaContracts5.Admin.Translations.Statistics.Request.GetQuery.Locales,
        entityTypes: MedusaContracts5.Admin.Translations.Statistics.Request.GetQuery.EntityTypes
    ) async throws(Medusa.Failure) -> Medusa.AdminTranslationStatisticsResponse {
        try await self.contract.admin.translations.statistics.get(MedusaContracts5.Admin.Translations.Statistics.Request.GetQuery(locales: locales, entityTypes: entityTypes))
    }
}
