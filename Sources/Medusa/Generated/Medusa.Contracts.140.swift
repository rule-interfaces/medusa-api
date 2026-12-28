import Medusa_Contracts_5
public import Medusa_Types
public import Medusa_Types_1

extension Medusa.Path.Admin.Translations {
    public struct Settings: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Admin.Translations {
    public var settings: Medusa.Path.Admin.Translations.Settings { .init(contract: contract) }
}

extension Medusa.Path.Admin.Translations.Settings {
    public func get(entityType: String? = nil, isActive: Bool? = nil) async throws(Medusa.Failure) -> Medusa.AdminTranslationSettingsResponse {
        try await self.contract.admin.translations.settings.get(MedusaContracts5.Admin.Translations.Settings.Request.GetQuery(entityType: entityType, isActive: isActive))
    }
}
