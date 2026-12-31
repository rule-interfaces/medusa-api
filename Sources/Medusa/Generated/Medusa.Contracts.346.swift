public import Medusa_Types
public import Medusa_Types_2

extension Medusa.Path.Store {
    public struct Currencies: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Store {
    public var currencies: Medusa.Path.Store.Currencies { .init(contract: contract) }
}

extension Medusa.Path.Store.Currencies {
    public func list(
        fields: String? = nil,
        offset: Double? = nil,
        limit: Double? = nil,
        order: String? = nil,
        q: String? = nil,
        code: MedusaContracts.API.Store.Currencies.Request.ListQuery.Code? = nil,
        and: [[String: String]]? = nil,
        or: [[String: String]]? = nil,
        withDeleted: Bool? = nil,
        locale: String? = nil,
        xMedusaLocale: String? = nil
    ) async throws(Medusa.Failure) -> Medusa.StoreCurrencyListResponse {
        try await self.contract.store.currencies.list(
            MedusaContracts.API.Store.Currencies.Request.ListQuery(
                fields: fields,
                offset: offset,
                limit: limit,
                order: order,
                q: q,
                code: code,
                and: and,
                or: or,
                withDeleted: withDeleted,
                locale: locale
            ),
            MedusaContracts.API.Store.Currencies.Request.ListHeaders(xMedusaLocale: xMedusaLocale)
        )
    }
}
