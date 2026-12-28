import Medusa_Contracts_5
public import Medusa_Types
public import Medusa_Types_1

extension Medusa.Path.Admin.Translations.Settings {
    public struct Batch: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Admin.Translations.Settings {
    public var batch: Medusa.Path.Admin.Translations.Settings.Batch { .init(contract: contract) }
}

extension Medusa.Path.Admin.Translations.Settings.Batch {
    public func create(
        create: [Medusa.AdminCreateTranslationSettings]? = nil,
        update: [Medusa.AdminUpdateTranslationSettings]? = nil,
        delete: [String]? = nil
    ) async throws(Medusa.Failure) -> Medusa.AdminBatchTranslationSettingsResponse {
        try await self.contract.admin.translations.settings.batch.create(MedusaContracts5.Admin.Translations.Settings.Batch.Request.Create(create: create, update: update, delete: delete))
    }
}
