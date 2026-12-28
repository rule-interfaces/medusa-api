public import Medusa_Contracts_3
public import Medusa_Types

extension Medusa.Path.Admin {
    public struct Payments: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Admin {
    public var payments: Medusa.Path.Admin.Payments { .init(contract: contract) }
}

extension Medusa.Path.Admin.Payments {
    public func list(
        fields: String? = nil,
        offset: Double? = nil,
        limit: Double? = nil,
        order: String? = nil,
        q: String? = nil,
        id: MedusaContracts3.Admin.Payments.Request.ListQuery.Id? = nil,
        paymentSessionId: MedusaContracts3.Admin.Payments.Request.ListQuery.PaymentSessionId? = nil,
        createdAt: MedusaContracts3.Admin.Payments.Request.ListQuery.CreatedAt? = nil,
        updatedAt: MedusaContracts3.Admin.Payments.Request.ListQuery.UpdatedAt? = nil,
        deletedAt: MedusaContracts3.Admin.Payments.Request.ListQuery.DeletedAt? = nil,
        and: [[String: String]]? = nil,
        or: [[String: String]]? = nil,
        withDeleted: Bool? = nil
    ) async throws(Medusa.Failure) -> MedusaContracts3.Admin.Payments.Reply.List {
        try await self.contract.admin.payments.list(
            MedusaContracts3.Admin.Payments.Request.ListQuery(
                fields: fields,
                offset: offset,
                limit: limit,
                order: order,
                q: q,
                id: id,
                paymentSessionId: paymentSessionId,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                and: and,
                or: or,
                withDeleted: withDeleted
            )
        )
    }
}
