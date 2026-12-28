public import Medusa_Contracts_1
public import Medusa_Types
public import Medusa_Types_1

extension Medusa.Path.Admin {
    public struct Currencies: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Admin {
    public var currencies: Medusa.Path.Admin.Currencies { .init(contract: contract) }
}

extension Medusa.Path.Admin.Currencies {
    public func list(
        fields: String? = nil,
        offset: Double? = nil,
        limit: Double? = nil,
        order: String? = nil,
        q: String? = nil,
        code: MedusaContracts1.Admin.Currencies.Request.ListQuery.Code? = nil,
        and: [[String: String]]? = nil,
        or: [[String: String]]? = nil,
        withDeleted: Bool? = nil
    ) async throws(Medusa.Failure) -> Medusa.AdminCurrencyListResponse {
        try await self.contract.admin.currencies.list(
            MedusaContracts1.Admin.Currencies.Request.ListQuery(fields: fields, offset: offset, limit: limit, order: order, q: q, code: code, and: and, or: or, withDeleted: withDeleted)
        )
    }
}
