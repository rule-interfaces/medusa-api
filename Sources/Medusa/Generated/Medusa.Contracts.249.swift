public import JSON
public import Medusa_Contracts_3
public import Medusa_Types_1
public import Medusa_Types_2

extension Medusa.Path.Admin.Product {
    public struct Variants: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Admin.Product {
    public var variants: Medusa.Path.Admin.Product.Variants { .init(contract: contract, id: id) }
}

extension Medusa.Path.Admin.Product.Variants {
    public func list(
        fields: String? = nil,
        offset: Double? = nil,
        limit: Double? = nil,
        order: String? = nil,
        q: String? = nil,
        id: MedusaContracts3.Admin.Products.Variants.Request.ListQuery.Id? = nil,
        manageInventory: Bool? = nil,
        allowBackorder: Bool? = nil,
        createdAt: MedusaContracts3.Admin.Products.Variants.Request.ListQuery.CreatedAt? = nil,
        updatedAt: MedusaContracts3.Admin.Products.Variants.Request.ListQuery.UpdatedAt? = nil,
        deletedAt: MedusaContracts3.Admin.Products.Variants.Request.ListQuery.DeletedAt? = nil,
        and: [[String: String]]? = nil,
        or: [[String: String]]? = nil,
        withDeleted: Bool? = nil,
        ean: MedusaContracts3.Admin.Products.Variants.Request.ListQuery.Ean? = nil,
        upc: MedusaContracts3.Admin.Products.Variants.Request.ListQuery.Upc? = nil,
        barcode: MedusaContracts3.Admin.Products.Variants.Request.ListQuery.Barcode? = nil,
        sku: MedusaContracts3.Admin.Products.Variants.Request.ListQuery.Sku? = nil
    ) async throws(Medusa.Failure) -> MedusaContracts3.Admin.Products.Variants.Reply.List {
        try await self.contract.admin.products.variants.list(
            id: self.id,
            MedusaContracts3.Admin.Products.Variants.Request.ListQuery(
                fields: fields,
                offset: offset,
                limit: limit,
                order: order,
                q: q,
                id: id,
                manageInventory: manageInventory,
                allowBackorder: allowBackorder,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                and: and,
                or: or,
                withDeleted: withDeleted,
                ean: ean,
                upc: upc,
                barcode: barcode,
                sku: sku
            )
        )
    }

    public func create(
        title: String,
        prices: [Medusa.AdminCreateProductVariantPrice],
        fields: String? = nil,
        sku: String? = nil,
        ean: String? = nil,
        upc: String? = nil,
        barcode: String? = nil,
        hsCode: String? = nil,
        midCode: String? = nil,
        allowBackorder: Bool? = nil,
        manageInventory: Bool? = nil,
        variantRank: Double? = nil,
        weight: Double? = nil,
        length: Double? = nil,
        height: Double? = nil,
        width: Double? = nil,
        originCountry: String? = nil,
        material: String? = nil,
        metadata: JSON? = nil,
        options: JSON? = nil,
        inventoryItems: [Medusa.AdminCreateProductVariantInventoryKit]? = nil,
        additionalData: JSON? = nil
    ) async throws(Medusa.Failure) -> Medusa.AdminProductResponse {
        try await self.contract.admin.products.variants.create(
            id: self.id,
            MedusaContracts3.Admin.Products.Variants.Request.CreateQuery(fields: fields),
            MedusaContracts3.Admin.Products.Variants.Request.Create(
                title: title,
                prices: prices,
                sku: sku,
                ean: ean,
                upc: upc,
                barcode: barcode,
                hsCode: hsCode,
                midCode: midCode,
                allowBackorder: allowBackorder,
                manageInventory: manageInventory,
                variantRank: variantRank,
                weight: weight,
                length: length,
                height: height,
                width: width,
                originCountry: originCountry,
                material: material,
                metadata: metadata,
                options: options,
                inventoryItems: inventoryItems,
                additionalData: additionalData
            )
        )
    }
}
