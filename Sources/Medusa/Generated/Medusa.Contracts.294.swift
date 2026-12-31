public import Medusa_Contracts_5
public import Medusa_Types_2

extension Medusa.Path.Admin {
    public struct StoreCreditAccount: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Admin {
    public func storeCreditAccount(_ id: String) -> Medusa.Path.Admin.StoreCreditAccount { .init(contract: contract, id: id) }
}

extension Medusa.Path.Admin.StoreCreditAccount {
    public func get(
        fields: String? = nil,
        id: MedusaContracts5.Admin.StoreCreditAccounts.Request.GetQuery.Id? = nil,
        customerId: MedusaContracts5.Admin.StoreCreditAccounts.Request.GetQuery.CustomerId? = nil,
        currencyCode: MedusaContracts5.Admin.StoreCreditAccounts.Request.GetQuery.CurrencyCode? = nil,
        createdAt: MedusaContracts5.Admin.StoreCreditAccounts.Request.GetQuery.CreatedAt? = nil,
        updatedAt: MedusaContracts5.Admin.StoreCreditAccounts.Request.GetQuery.UpdatedAt? = nil,
        and: [[String: String]]? = nil,
        or: [[String: String]]? = nil,
        limit: Double? = nil,
        offset: Double? = nil,
        order: String? = nil,
        code: MedusaContracts5.Admin.StoreCreditAccounts.Request.GetQuery.Code? = nil,
        withDeleted: Bool? = nil
    ) async throws(Medusa.Failure) -> Medusa.AdminStoreCreditAccountResponse {
        try await self.contract.admin.storeCreditAccounts.get(
            id: self.id,
            MedusaContracts5.Admin.StoreCreditAccounts.Request.GetQuery(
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

    public func credit(amount: Double, note: String? = nil) async throws(Medusa.Failure) -> Medusa.AdminStoreCreditAccountResponse {
        try await self.contract.admin.storeCreditAccounts.credit(id: self.id, MedusaContracts5.Admin.StoreCreditAccounts.Request.Credit(amount: amount, note: note))
    }

    public func debit(amount: Double, note: String? = nil) async throws(Medusa.Failure) -> Medusa.AdminStoreCreditAccountResponse {
        try await self.contract.admin.storeCreditAccounts.debit(id: self.id, MedusaContracts5.Admin.StoreCreditAccounts.Request.Debit(amount: amount, note: note))
    }
}
