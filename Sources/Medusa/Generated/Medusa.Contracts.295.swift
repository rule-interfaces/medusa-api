public import Medusa_Contracts_5
public import Medusa_Types_2

extension Medusa.Path.Admin.StoreCreditAccount {
    public struct Transactions: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Admin.StoreCreditAccount {
    public var transactions: Medusa.Path.Admin.StoreCreditAccount.Transactions { .init(contract: contract, id: id) }
}

extension Medusa.Path.Admin.StoreCreditAccount.Transactions {
    public func list(
        id: MedusaContracts5.Admin.StoreCreditAccounts.Transactions.Request.ListQuery.Id? = nil,
        transactionGroupId: MedusaContracts5.Admin.StoreCreditAccounts.Transactions.Request.ListQuery.TransactionGroupId? = nil,
        createdAt: MedusaContracts5.Admin.StoreCreditAccounts.Transactions.Request.ListQuery.CreatedAt? = nil,
        updatedAt: MedusaContracts5.Admin.StoreCreditAccounts.Transactions.Request.ListQuery.UpdatedAt? = nil,
        limit: Double? = nil,
        offset: Double? = nil,
        order: String? = nil,
        fields: String? = nil,
        and: [[String: String]]? = nil,
        or: [[String: String]]? = nil,
        q: String? = nil,
        withDeleted: Bool? = nil
    ) async throws(Medusa.Failure) -> Medusa.AdminTransactionsResponse {
        try await self.contract.admin.storeCreditAccounts.transactions.list(
            id: self.id,
            MedusaContracts5.Admin.StoreCreditAccounts.Transactions.Request.ListQuery(
                id: id,
                transactionGroupId: transactionGroupId,
                createdAt: createdAt,
                updatedAt: updatedAt,
                limit: limit,
                offset: offset,
                order: order,
                fields: fields,
                and: and,
                or: or,
                q: q,
                withDeleted: withDeleted
            )
        )
    }
}
