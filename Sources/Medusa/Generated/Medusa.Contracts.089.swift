public import Medusa_Contracts_2
public import Medusa_Types
public import Medusa_Types_1

extension Medusa.Path.Admin {
    public struct Locales: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Admin {
    public var locales: Medusa.Path.Admin.Locales { .init(contract: contract) }
}

extension Medusa.Path.Admin.Locales {
    public func list(
        q: String? = nil,
        code: MedusaContracts2.Admin.Locales.Request.ListQuery.Code? = nil,
        limit: Double? = nil,
        offset: Double? = nil,
        order: String? = nil,
        withDeleted: Bool? = nil,
        fields: String? = nil,
        and: [[String: String]]? = nil,
        or: [[String: String]]? = nil
    ) async throws(Medusa.Failure) -> Medusa.AdminLocaleListResponse {
        try await self.contract.admin.locales.list(
            MedusaContracts2.Admin.Locales.Request.ListQuery(q: q, code: code, limit: limit, offset: offset, order: order, withDeleted: withDeleted, fields: fields, and: and, or: or)
        )
    }
}
