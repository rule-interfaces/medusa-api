public import Medusa_Types
public import Medusa_Types_2

extension Medusa.Path.Store {
    public struct StoreCreditAccounts: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Store {
    public var storeCreditAccounts: Medusa.Path.Store.StoreCreditAccounts { .init(contract: contract) }
}

extension Medusa.Path.Store.StoreCreditAccounts {
    public func list(
        currencyCode: String? = nil,
        createdAt: MedusaContracts.API.Store.StoreCreditAccounts.Request.ListQuery.CreatedAt? = nil,
        updatedAt: MedusaContracts.API.Store.StoreCreditAccounts.Request.ListQuery.UpdatedAt? = nil,
        limit: Double? = nil,
        offset: Double? = nil,
        order: String? = nil,
        fields: String? = nil,
        and: [[String: String]]? = nil,
        or: [[String: String]]? = nil,
        locale: String? = nil,
        withDeleted: Bool? = nil,
        xMedusaLocale: String? = nil
    ) async throws(Medusa.Failure) -> Medusa.StoreStoreCreditAccountsResponse {
        try await self.contract.store.storeCreditAccounts.list(
            MedusaContracts.API.Store.StoreCreditAccounts.Request.ListQuery(
                currencyCode: currencyCode,
                createdAt: createdAt,
                updatedAt: updatedAt,
                limit: limit,
                offset: offset,
                order: order,
                fields: fields,
                and: and,
                or: or,
                locale: locale,
                withDeleted: withDeleted
            ),
            MedusaContracts.API.Store.StoreCreditAccounts.Request.ListHeaders(xMedusaLocale: xMedusaLocale)
        )
    }
}
