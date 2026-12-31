public import Medusa_Types
public import Medusa_Types_2

extension Medusa.Path.Store {
    public struct Products: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Store {
    public var products: Medusa.Path.Store.Products { .init(contract: contract) }
}

extension Medusa.Path.Store.Products {
    public func list(
        fields: String? = nil,
        offset: Double? = nil,
        limit: Double? = nil,
        order: String? = nil,
        and: [[String: String]]? = nil,
        or: [[String: String]]? = nil,
        q: String? = nil,
        id: MedusaContracts.API.Store.Products.Request.ListQuery.Id? = nil,
        title: MedusaContracts.API.Store.Products.Request.ListQuery.Title? = nil,
        handle: MedusaContracts.API.Store.Products.Request.ListQuery.Handle? = nil,
        isGiftcard: Bool? = nil,
        collectionId: MedusaContracts.API.Store.Products.Request.ListQuery.CollectionId? = nil,
        tagId: MedusaContracts.API.Store.Products.Request.ListQuery.TagId? = nil,
        typeId: MedusaContracts.API.Store.Products.Request.ListQuery.TypeId? = nil,
        createdAt: MedusaContracts.API.Store.Products.Request.ListQuery.CreatedAt? = nil,
        updatedAt: MedusaContracts.API.Store.Products.Request.ListQuery.UpdatedAt? = nil,
        regionId: String? = nil,
        province: String? = nil,
        salesChannelId: MedusaContracts.API.Store.Products.Request.ListQuery.SalesChannelId? = nil,
        categoryId: MedusaContracts.API.Store.Products.Request.ListQuery.CategoryId? = nil,
        variants: MedusaContracts.API.Store.Products.Request.ListQuery.Variants? = nil,
        countryCode: String? = nil,
        cartId: String? = nil,
        locale: String? = nil,
        externalId: MedusaContracts.API.Store.Products.Request.ListQuery.ExternalId? = nil,
        optionValueId: MedusaContracts.API.Store.Products.Request.ListQuery.OptionValueId? = nil,
        optionId: MedusaContracts.API.Store.Products.Request.ListQuery.OptionId? = nil,
        xMedusaLocale: String? = nil
    ) async throws(Medusa.Failure) -> Medusa.StoreProductListResponse {
        try await self.contract.store.products.list(
            MedusaContracts.API.Store.Products.Request.ListQuery(
                fields: fields,
                offset: offset,
                limit: limit,
                order: order,
                and: and,
                or: or,
                q: q,
                id: id,
                title: title,
                handle: handle,
                isGiftcard: isGiftcard,
                collectionId: collectionId,
                tagId: tagId,
                typeId: typeId,
                createdAt: createdAt,
                updatedAt: updatedAt,
                regionId: regionId,
                province: province,
                salesChannelId: salesChannelId,
                categoryId: categoryId,
                variants: variants,
                countryCode: countryCode,
                cartId: cartId,
                locale: locale,
                externalId: externalId,
                optionValueId: optionValueId,
                optionId: optionId
            ),
            MedusaContracts.API.Store.Products.Request.ListHeaders(xMedusaLocale: xMedusaLocale)
        )
    }
}
