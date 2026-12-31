public import JSON
public import Medusa_Contracts_5
public import Medusa_Types_2

extension Medusa.Path.Admin {
    public struct StoreCreditAccounts: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Admin {
    public var storeCreditAccounts: Medusa.Path.Admin.StoreCreditAccounts { .init(contract: contract) }
}

extension Medusa.Path.Admin.StoreCreditAccounts {
    public func list(
        fields: String? = nil,
        id: MedusaContracts5.Admin.StoreCreditAccounts.Request.ListQuery.Id? = nil,
        customerId: MedusaContracts5.Admin.StoreCreditAccounts.Request.ListQuery.CustomerId? = nil,
        currencyCode: MedusaContracts5.Admin.StoreCreditAccounts.Request.ListQuery.CurrencyCode? = nil,
        createdAt: MedusaContracts5.Admin.StoreCreditAccounts.Request.ListQuery.CreatedAt? = nil,
        updatedAt: MedusaContracts5.Admin.StoreCreditAccounts.Request.ListQuery.UpdatedAt? = nil,
        and: [[String: String]]? = nil,
        or: [[String: String]]? = nil,
        limit: Double? = nil,
        offset: Double? = nil,
        order: String? = nil,
        code: MedusaContracts5.Admin.StoreCreditAccounts.Request.ListQuery.Code? = nil,
        withDeleted: Bool? = nil
    ) async throws(Medusa.Failure) -> Medusa.AdminStoreCreditAccountsResponse {
        try await self.contract.admin.storeCreditAccounts.list(
            MedusaContracts5.Admin.StoreCreditAccounts.Request.ListQuery(
                fields: fields,
                id: id,
                customerId: customerId,
                currencyCode: currencyCode,
                createdAt: createdAt,
                updatedAt: updatedAt,
                and: and,
                or: or,
                limit: limit,
                offset: offset,
                order: order,
                code: code,
                withDeleted: withDeleted
            )
        )
    }

    public func create(currencyCode: String, customerId: String? = nil, metadata: JSON? = nil) async throws(Medusa.Failure) -> Medusa.AdminStoreCreditAccountResponse {
        try await self.contract.admin.storeCreditAccounts.create(MedusaContracts5.Admin.StoreCreditAccounts.Request.Create(currencyCode: currencyCode, customerId: customerId, metadata: metadata))
    }
}
