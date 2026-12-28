public import Medusa_Contracts_5
public import Medusa_Types

extension Medusa.Path.Admin {
    public struct TaxProviders: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Admin {
    public var taxProviders: Medusa.Path.Admin.TaxProviders { .init(contract: contract) }
}

extension Medusa.Path.Admin.TaxProviders {
    public func list(
        fields: String? = nil,
        offset: Double? = nil,
        limit: Double? = nil,
        order: String? = nil,
        id: MedusaContracts5.Admin.TaxProviders.Request.ListQuery.Id? = nil,
        isEnabled: Bool? = nil,
        and: [[String: String]]? = nil,
        or: [[String: String]]? = nil,
        withDeleted: Bool? = nil
    ) async throws(Medusa.Failure) -> MedusaContracts5.Admin.TaxProviders.Reply.List {
        try await self.contract.admin.taxProviders.list(
            MedusaContracts5.Admin.TaxProviders.Request.ListQuery(fields: fields, offset: offset, limit: limit, order: order, id: id, isEnabled: isEnabled, and: and, or: or, withDeleted: withDeleted)
        )
    }
}
