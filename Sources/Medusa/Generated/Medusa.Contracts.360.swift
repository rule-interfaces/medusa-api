public import Medusa_Types

extension Medusa.Path.Store {
    public struct ProductVariants: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Store {
    public var productVariants: Medusa.Path.Store.ProductVariants { .init(contract: contract) }
}

extension Medusa.Path.Store.ProductVariants {
    public func list(
        locale: String? = nil,
        sku: MedusaContracts.API.Store.ProductVariants.Request.ListQuery.Sku? = nil,
        manageInventory: Bool? = nil,
        allowBackorder: Bool? = nil,
        productId: MedusaContracts.API.Store.ProductVariants.Request.ListQuery.ProductId? = nil,
        q: String? = nil,
        id: MedusaContracts.API.Store.ProductVariants.Request.ListQuery.Id? = nil,
        options: MedusaContracts.API.Store.ProductVariants.Request.ListQuery.Options? = nil,
        createdAt: MedusaContracts.API.Store.ProductVariants.Request.ListQuery.CreatedAt? = nil,
        updatedAt: MedusaContracts.API.Store.ProductVariants.Request.ListQuery.UpdatedAt? = nil,
        deletedAt: MedusaContracts.API.Store.ProductVariants.Request.ListQuery.DeletedAt? = nil,
        limit: Double? = nil,
        offset: Double? = nil,
        order: String? = nil,
        withDeleted: Bool? = nil,
        fields: String? = nil,
        and: [[String: String]]? = nil,
        or: [[String: String]]? = nil,
        xMedusaLocale: String? = nil
    ) async throws(Medusa.Failure) -> MedusaContracts.API.Store.ProductVariants.Reply.List {
        try await self.contract.store.productVariants.list(
            MedusaContracts.API.Store.ProductVariants.Request.ListQuery(
                locale: locale,
                sku: sku,
                manageInventory: manageInventory,
                allowBackorder: allowBackorder,
                productId: productId,
                q: q,
                id: id,
                options: options,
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
            ),
            MedusaContracts.API.Store.ProductVariants.Request.ListHeaders(xMedusaLocale: xMedusaLocale)
        )
    }
}
