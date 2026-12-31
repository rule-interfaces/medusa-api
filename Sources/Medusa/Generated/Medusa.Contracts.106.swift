public import JSON
public import Medusa_Contracts_3
public import Medusa_Types_1
public import Medusa_Types_2

extension Medusa.Path.Admin {
    public struct Products: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Admin {
    public var products: Medusa.Path.Admin.Products { .init(contract: contract) }
}

extension Medusa.Path.Admin.Products {
    public func list(
        fields: String? = nil,
        offset: Double? = nil,
        limit: Double? = nil,
        order: String? = nil,
        priceListId: MedusaContracts3.Admin.Products.Request.ListQuery.PriceListId? = nil,
        q: String? = nil,
        status: [MedusaContracts3.Admin.Products.Request.ListQuery.Status]? = nil,
        salesChannelId: MedusaContracts3.Admin.Products.Request.ListQuery.SalesChannelId? = nil,
        title: MedusaContracts3.Admin.Products.Request.ListQuery.Title? = nil,
        handle: MedusaContracts3.Admin.Products.Request.ListQuery.Handle? = nil,
        id: MedusaContracts3.Admin.Products.Request.ListQuery.Id? = nil,
        isGiftcard: Bool? = nil,
        typeId: MedusaContracts3.Admin.Products.Request.ListQuery.TypeId? = nil,
        categoryId: MedusaContracts3.Admin.Products.Request.ListQuery.CategoryId? = nil,
        createdAt: MedusaContracts3.Admin.Products.Request.ListQuery.CreatedAt? = nil,
        updatedAt: MedusaContracts3.Admin.Products.Request.ListQuery.UpdatedAt? = nil,
        deletedAt: MedusaContracts3.Admin.Products.Request.ListQuery.DeletedAt? = nil,
        and: [[String: String]]? = nil,
        or: [[String: String]]? = nil,
        collectionId: MedusaContracts3.Admin.Products.Request.ListQuery.CollectionId? = nil,
        variants: MedusaContracts3.Admin.Products.Request.ListQuery.Variants? = nil,
        withDeleted: Bool? = nil,
        externalId: MedusaContracts3.Admin.Products.Request.ListQuery.ExternalId? = nil,
        tagId: MedusaContracts3.Admin.Products.Request.ListQuery.TagId? = nil,
        optionId: MedusaContracts3.Admin.Products.Request.ListQuery.OptionId? = nil,
        optionValueId: MedusaContracts3.Admin.Products.Request.ListQuery.OptionValueId? = nil
    ) async throws(Medusa.Failure) -> MedusaContracts3.Admin.Products.Reply.List {
        try await self.contract.admin.products.list(
            MedusaContracts3.Admin.Products.Request.ListQuery(
                fields: fields,
                offset: offset,
                limit: limit,
                order: order,
                priceListId: priceListId,
                q: q,
                status: status,
                salesChannelId: salesChannelId,
                title: title,
                handle: handle,
                id: id,
                isGiftcard: isGiftcard,
                typeId: typeId,
                categoryId: categoryId,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                and: and,
                or: or,
                collectionId: collectionId,
                variants: variants,
                withDeleted: withDeleted,
                externalId: externalId,
                tagId: tagId,
                optionId: optionId,
                optionValueId: optionValueId
            )
        )
    }

    public func create(
        title: String,
        fields: String? = nil,
        subtitle: String? = nil,
        description: String? = nil,
        isGiftcard: Bool? = nil,
        discountable: Bool? = nil,
        images: [MedusaContracts3.Admin.Products.Request.Create.Images]? = nil,
        thumbnail: String? = nil,
        handle: String? = nil,
        status: MedusaContracts3.Admin.Products.Request.Create.Status? = nil,
        typeId: String? = nil,
        collectionId: String? = nil,
        categories: [MedusaContracts3.Admin.Products.Request.Create.Categories]? = nil,
        tags: [MedusaContracts3.Admin.Products.Request.Create.Tags]? = nil,
        options: [MedusaContracts3.Admin.Products.Request.Create.Options]? = nil,
        variants: [Medusa.AdminCreateProductVariant]? = nil,
        salesChannels: [MedusaContracts3.Admin.Products.Request.Create.SalesChannels]? = nil,
        weight: Double? = nil,
        length: Double? = nil,
        height: Double? = nil,
        width: Double? = nil,
        hsCode: String? = nil,
        midCode: String? = nil,
        originCountry: String? = nil,
        material: String? = nil,
        metadata: JSON? = nil,
        externalId: String? = nil,
        shippingProfileId: String? = nil,
        additionalData: JSON? = nil
    ) async throws(Medusa.Failure) -> Medusa.AdminProductResponse {
        try await self.contract.admin.products.create(
            MedusaContracts3.Admin.Products.Request.CreateQuery(fields: fields),
            MedusaContracts3.Admin.Products.Request.Create(
                title: title,
                subtitle: subtitle,
                description: description,
                isGiftcard: isGiftcard,
                discountable: discountable,
                images: images,
                thumbnail: thumbnail,
                handle: handle,
                status: status,
                typeId: typeId,
                collectionId: collectionId,
                categories: categories,
                tags: tags,
                options: options,
                variants: variants,
                salesChannels: salesChannels,
                weight: weight,
                length: length,
                height: height,
                width: width,
                hsCode: hsCode,
                midCode: midCode,
                originCountry: originCountry,
                material: material,
                metadata: metadata,
                externalId: externalId,
                shippingProfileId: shippingProfileId,
                additionalData: additionalData
            )
        )
    }
}
