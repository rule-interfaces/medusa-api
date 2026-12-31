public import JSON
public import Medusa_Contracts_3
public import Medusa_Types_1
public import Medusa_Types_2

extension Medusa.Path.Admin {
    public struct Product: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Admin {
    public func product(_ id: String) -> Medusa.Path.Admin.Product { .init(contract: contract, id: id) }
}

extension Medusa.Path.Admin.Product {
    public func get(fields: String? = nil) async throws(Medusa.Failure) -> Medusa.AdminProductResponse {
        try await self.contract.admin.products.get(id: self.id, MedusaContracts3.Admin.Products.Request.GetQuery(fields: fields))
    }

    public func update(
        fields: String? = nil,
        title: String? = nil,
        subtitle: String? = nil,
        description: String? = nil,
        isGiftcard: Bool? = nil,
        discountable: Bool? = nil,
        images: [MedusaContracts3.Admin.Products.Request.Update.Images]? = nil,
        thumbnail: String? = nil,
        handle: String? = nil,
        status: MedusaContracts3.Admin.Products.Request.Update.Status? = nil,
        typeId: String? = nil,
        collectionId: String? = nil,
        categories: [MedusaContracts3.Admin.Products.Request.Update.Categories]? = nil,
        tags: [MedusaContracts3.Admin.Products.Request.Update.Tags]? = nil,
        options: [Medusa.AdminUpdateProductOption]? = nil,
        variants: [MedusaContracts3.Admin.Products.Request.Update.Variants]? = nil,
        salesChannels: [MedusaContracts3.Admin.Products.Request.Update.SalesChannels]? = nil,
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
        additionalData: JSON? = nil
    ) async throws(Medusa.Failure) -> Medusa.AdminProductResponse {
        try await self.contract.admin.products.update(
            id: self.id,
            MedusaContracts3.Admin.Products.Request.UpdateQuery(fields: fields),
            MedusaContracts3.Admin.Products.Request.Update(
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
                additionalData: additionalData
            )
        )
    }

    public func delete() async throws(Medusa.Failure) -> Medusa.AdminProductDeleteResponse { try await self.contract.admin.products.delete(id: self.id) }
}
