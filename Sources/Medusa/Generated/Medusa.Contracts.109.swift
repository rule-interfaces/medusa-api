public import Medusa_Contracts_4
public import Medusa_Types
public import Medusa_Types_1

extension Medusa.Path.Admin.Products {
    public struct Export: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Admin.Products {
    public var export: Medusa.Path.Admin.Products.Export { .init(contract: contract) }
}

extension Medusa.Path.Admin.Products.Export {
    public func create(
        fields: String? = nil,
        tags: MedusaContracts4.Admin.Products.Export.Request.CreateQuery.Tags? = nil,
        variants: MedusaContracts4.Admin.Products.Export.Request.CreateQuery.Variants? = nil,
        title: MedusaContracts4.Admin.Products.Export.Request.CreateQuery.Title? = nil,
        status: [MedusaContracts4.Admin.Products.Export.Request.CreateQuery.Status]? = nil,
        id: MedusaContracts4.Admin.Products.Export.Request.CreateQuery.Id? = nil,
        salesChannelId: MedusaContracts4.Admin.Products.Export.Request.CreateQuery.SalesChannelId? = nil,
        createdAt: MedusaContracts4.Admin.Products.Export.Request.CreateQuery.CreatedAt? = nil,
        updatedAt: MedusaContracts4.Admin.Products.Export.Request.CreateQuery.UpdatedAt? = nil,
        handle: MedusaContracts4.Admin.Products.Export.Request.CreateQuery.Handle? = nil,
        isGiftcard: Bool? = nil,
        collectionId: MedusaContracts4.Admin.Products.Export.Request.CreateQuery.CollectionId? = nil,
        typeId: MedusaContracts4.Admin.Products.Export.Request.CreateQuery.TypeId? = nil,
        deletedAt: MedusaContracts4.Admin.Products.Export.Request.CreateQuery.DeletedAt? = nil,
        order: String? = nil,
        q: String? = nil,
        categoryId: MedusaContracts4.Admin.Products.Export.Request.CreateQuery.CategoryId? = nil,
        limit: Double? = nil,
        offset: Double? = nil,
        withDeleted: Bool? = nil,
        and: [[String: String]]? = nil,
        or: [[String: String]]? = nil,
        priceListId: MedusaContracts4.Admin.Products.Export.Request.CreateQuery.PriceListId? = nil,
        externalId: MedusaContracts4.Admin.Products.Export.Request.CreateQuery.ExternalId? = nil,
        tagId: MedusaContracts4.Admin.Products.Export.Request.CreateQuery.TagId? = nil,
        optionId: MedusaContracts4.Admin.Products.Export.Request.CreateQuery.OptionId? = nil,
        optionValueId: MedusaContracts4.Admin.Products.Export.Request.CreateQuery.OptionValueId? = nil
    ) async throws(Medusa.Failure) -> Medusa.AdminExportProductResponse {
        try await self.contract.admin.products.export.create(
            MedusaContracts4.Admin.Products.Export.Request.CreateQuery(
                fields: fields,
                tags: tags,
                variants: variants,
                title: title,
                status: status,
                id: id,
                salesChannelId: salesChannelId,
                createdAt: createdAt,
                updatedAt: updatedAt,
                handle: handle,
                isGiftcard: isGiftcard,
                collectionId: collectionId,
                typeId: typeId,
                deletedAt: deletedAt,
                order: order,
                q: q,
                categoryId: categoryId,
                limit: limit,
                offset: offset,
                withDeleted: withDeleted,
                and: and,
                or: or,
                priceListId: priceListId,
                externalId: externalId,
                tagId: tagId,
                optionId: optionId,
                optionValueId: optionValueId
            )
        )
    }
}
