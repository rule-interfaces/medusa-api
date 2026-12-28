public import Medusa_Contracts_4
public import Medusa_Types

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
        id: MedusaContracts4.Admin.Products.Variants.Request.ListQuery.Id? = nil,
        manageInventory: Bool? = nil,
        allowBackorder: Bool? = nil,
        createdAt: MedusaContracts4.Admin.Products.Variants.Request.ListQuery.CreatedAt? = nil,
        updatedAt: MedusaContracts4.Admin.Products.Variants.Request.ListQuery.UpdatedAt? = nil,
        deletedAt: MedusaContracts4.Admin.Products.Variants.Request.ListQuery.DeletedAt? = nil,
        and: [[String: String]]? = nil,
        or: [[String: String]]? = nil,
        withDeleted: Bool? = nil,
        ean: MedusaContracts4.Admin.Products.Variants.Request.ListQuery.Ean? = nil,
        upc: MedusaContracts4.Admin.Products.Variants.Request.ListQuery.Upc? = nil,
        barcode: MedusaContracts4.Admin.Products.Variants.Request.ListQuery.Barcode? = nil,
        sku: MedusaContracts4.Admin.Products.Variants.Request.ListQuery.Sku? = nil
    ) async throws(Medusa.Failure) -> MedusaContracts4.Admin.Products.Variants.Reply.List {
        try await self.contract.admin.products.variants.list(
            id: self.id,
            MedusaContracts4.Admin.Products.Variants.Request.ListQuery(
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
        _ query: MedusaContracts4.Admin.Products.Variants.Request.CreateQuery,
        _ request: MedusaContracts4.Admin.Products.Variants.Request.Create
    ) async throws(Medusa.Failure) -> Medusa.AdminProductResponse {
        try await self.contract.admin.products.variants.create(id: self.id, query, request)
    }
}
