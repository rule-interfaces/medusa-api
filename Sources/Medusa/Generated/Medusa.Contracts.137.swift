import Medusa_Contracts_5
public import Medusa_Types
public import Medusa_Types_1
public import Medusa_Types_2

extension Medusa.Path.Admin.Translations {
    public struct Batch: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Admin.Translations {
    public var batch: Medusa.Path.Admin.Translations.Batch { .init(contract: contract) }
}

extension Medusa.Path.Admin.Translations.Batch {
    public func create(
        create: [Medusa.AdminCreateTranslation]? = nil,
        update: [Medusa.AdminUpdateTranslation]? = nil,
        delete: [String]? = nil
    ) async throws(Medusa.Failure) -> Medusa.AdminTranslationsBatchResponse {
        try await self.contract.admin.translations.batch.create(MedusaContracts5.Admin.Translations.Batch.Request.Create(create: create, update: update, delete: delete))
    }
}
