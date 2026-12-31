public import Medusa_Types

extension Medusa.Path.Store {
    public struct ProductOptions: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Store {
    public var productOptions: Medusa.Path.Store.ProductOptions { .init(contract: contract) }
}

extension Medusa.Path.Store.ProductOptions {
    public func list(
        locale: String? = nil,
        q: String? = nil,
        title: MedusaContracts.API.Store.ProductOptions.Request.ListQuery.Title? = nil,
        isExclusive: Bool? = nil,
        createdAt: MedusaContracts.API.Store.ProductOptions.Request.ListQuery.CreatedAt? = nil,
        updatedAt: MedusaContracts.API.Store.ProductOptions.Request.ListQuery.UpdatedAt? = nil,
        deletedAt: MedusaContracts.API.Store.ProductOptions.Request.ListQuery.DeletedAt? = nil,
        limit: Double? = nil,
        offset: Double? = nil,
        order: String? = nil,
        withDeleted: Bool? = nil,
        fields: String? = nil,
        and: [[String: String]]? = nil,
        or: [[String: String]]? = nil,
        id: MedusaContracts.API.Store.ProductOptions.Request.ListQuery.Id? = nil,
        xMedusaLocale: String? = nil
    ) async throws(Medusa.Failure) -> MedusaContracts.API.Store.ProductOptions.Reply.List {
        try await self.contract.store.productOptions.list(
            MedusaContracts.API.Store.ProductOptions.Request.ListQuery(
                locale: locale,
                q: q,
                title: title,
                isExclusive: isExclusive,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                limit: limit,
                offset: offset,
                order: order,
                withDeleted: withDeleted,
                fields: fields,
                and: and,
                or: or,
                id: id
            ),
            MedusaContracts.API.Store.ProductOptions.Request.ListHeaders(xMedusaLocale: xMedusaLocale)
        )
    }
}
