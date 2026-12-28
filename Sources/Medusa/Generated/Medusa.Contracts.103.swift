public import JSON
public import Medusa_Contracts_3
public import Medusa_Types
public import Medusa_Types_1

extension Medusa.Path.Admin {
    public struct ProductOptions: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Admin {
    public var productOptions: Medusa.Path.Admin.ProductOptions { .init(contract: contract) }
}

extension Medusa.Path.Admin.ProductOptions {
    public func list(
        title: MedusaContracts3.Admin.ProductOptions.Request.ListQuery.Title? = nil,
        createdAt: MedusaContracts3.Admin.ProductOptions.Request.ListQuery.CreatedAt? = nil,
        updatedAt: MedusaContracts3.Admin.ProductOptions.Request.ListQuery.UpdatedAt? = nil,
        deletedAt: MedusaContracts3.Admin.ProductOptions.Request.ListQuery.DeletedAt? = nil,
        order: String? = nil,
        q: String? = nil,
        isExclusive: Bool? = nil,
        limit: Double? = nil,
        offset: Double? = nil,
        withDeleted: Bool? = nil,
        fields: String? = nil,
        and: [[String: String]]? = nil,
        or: [[String: String]]? = nil,
        id: MedusaContracts3.Admin.ProductOptions.Request.ListQuery.Id? = nil
    ) async throws(Medusa.Failure) -> MedusaContracts3.Admin.ProductOptions.Reply.List {
        try await self.contract.admin.productOptions.list(
            MedusaContracts3.Admin.ProductOptions.Request.ListQuery(
                title: title,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                order: order,
                q: q,
                isExclusive: isExclusive,
                limit: limit,
                offset: offset,
                withDeleted: withDeleted,
                fields: fields,
                and: and,
                or: or,
                id: id
            )
        )
    }

    public func create(title: String, values: [String], ranks: JSON? = nil, isExclusive: Bool? = nil) async throws(Medusa.Failure) -> Medusa.AdminProductOptionResponse {
        try await self.contract.admin.productOptions.create(MedusaContracts3.Admin.ProductOptions.Request.Create(title: title, values: values, ranks: ranks, isExclusive: isExclusive))
    }
}
