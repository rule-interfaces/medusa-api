public import Medusa_Contracts_3
public import Medusa_Types

extension Medusa.Path.Admin.ProductOption {
    public struct Values: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Admin.ProductOption {
    public var values: Medusa.Path.Admin.ProductOption.Values { .init(contract: contract, id: id) }
}

extension Medusa.Path.Admin.ProductOption.Values {
    public func list(
        q: String? = nil,
        id: MedusaContracts3.Admin.ProductOptions.Values.Request.ListQuery.Id? = nil,
        value: MedusaContracts3.Admin.ProductOptions.Values.Request.ListQuery.Value? = nil,
        optionId: MedusaContracts3.Admin.ProductOptions.Values.Request.ListQuery.OptionId? = nil,
        createdAt: MedusaContracts3.Admin.ProductOptions.Values.Request.ListQuery.CreatedAt? = nil,
        updatedAt: MedusaContracts3.Admin.ProductOptions.Values.Request.ListQuery.UpdatedAt? = nil,
        deletedAt: MedusaContracts3.Admin.ProductOptions.Values.Request.ListQuery.DeletedAt? = nil,
        limit: Double? = nil,
        offset: Double? = nil,
        order: String? = nil,
        withDeleted: Bool? = nil,
        fields: String? = nil,
        and: [[String: String]]? = nil,
        or: [[String: String]]? = nil
    ) async throws(Medusa.Failure) -> MedusaContracts3.Admin.ProductOptions.Values.Reply.List {
        try await self.contract.admin.productOptions.values.list(
            id: self.id,
            MedusaContracts3.Admin.ProductOptions.Values.Request.ListQuery(
                q: q,
                id: id,
                value: value,
                optionId: optionId,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                limit: limit,
                offset: offset,
                order: order,
                withDeleted: withDeleted,
                fields: fields,
                and: and,
                or: or
            )
        )
    }
}
