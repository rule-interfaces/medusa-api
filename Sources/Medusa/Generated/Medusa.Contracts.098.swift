public import Medusa_Contracts_3
public import Medusa_Types

extension Medusa.Path.Admin.Payments {
    public struct PaymentProviders: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Admin.Payments {
    public var paymentProviders: Medusa.Path.Admin.Payments.PaymentProviders { .init(contract: contract) }
}

extension Medusa.Path.Admin.Payments.PaymentProviders {
    public func list(
        id: MedusaContracts3.Admin.Payments.PaymentProviders.Request.ListQuery.Id,
        fields: String? = nil,
        offset: Double? = nil,
        limit: Double? = nil,
        order: String? = nil,
        isEnabled: Bool? = nil,
        and: [[String: String]]? = nil,
        or: [[String: String]]? = nil,
        withDeleted: Bool? = nil
    ) async throws(Medusa.Failure) -> MedusaContracts3.Admin.Payments.PaymentProviders.Reply.List {
        try await self.contract.admin.payments.paymentProviders.list(
            MedusaContracts3.Admin.Payments.PaymentProviders.Request.ListQuery(
                id: id,
                fields: fields,
                offset: offset,
                limit: limit,
                order: order,
                isEnabled: isEnabled,
                and: and,
                or: or,
                withDeleted: withDeleted
            )
        )
    }
}
