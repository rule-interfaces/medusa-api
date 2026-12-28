public import Medusa_Contracts_5
public import Medusa_Types

extension Medusa.Path.Admin {
    public struct Translations: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Admin {
    public var translations: Medusa.Path.Admin.Translations { .init(contract: contract) }
}

extension Medusa.Path.Admin.Translations {
    public func list(
        q: String? = nil,
        referenceId: MedusaContracts5.Admin.Translations.Request.ListQuery.ReferenceId? = nil,
        reference: String? = nil,
        localeCode: MedusaContracts5.Admin.Translations.Request.ListQuery.LocaleCode? = nil,
        limit: Double? = nil,
        offset: Double? = nil,
        order: String? = nil,
        withDeleted: Bool? = nil,
        fields: String? = nil,
        and: [[String: String]]? = nil,
        or: [[String: String]]? = nil
    ) async throws(Medusa.Failure) -> MedusaContracts5.Admin.Translations.Reply.List {
        try await self.contract.admin.translations.list(
            MedusaContracts5.Admin.Translations.Request.ListQuery(
                q: q,
                referenceId: referenceId,
                reference: reference,
                localeCode: localeCode,
                limit: limit,
                offset: offset,
                order: order,
                withDeleted: withDeleted,
                fields: fields,
                and: and,
                or: or
            )
        )
    }
}
