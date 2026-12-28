public import Medusa_Contracts_3
public import Medusa_Types

extension Medusa.Path.Admin {
    public struct ProductVariants: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Admin {
    public var productVariants: Medusa.Path.Admin.ProductVariants { .init(contract: contract) }
}

extension Medusa.Path.Admin.ProductVariants {
    public func list(
        fields: String? = nil,
        offset: Double? = nil,
        limit: Double? = nil,
        order: String? = nil,
        q: String? = nil,
        id: MedusaContracts3.Admin.ProductVariants.Request.ListQuery.Id? = nil,
        manageInventory: Bool? = nil,
        allowBackorder: Bool? = nil,
        createdAt: MedusaContracts3.Admin.ProductVariants.Request.ListQuery.CreatedAt? = nil,
        updatedAt: MedusaContracts3.Admin.ProductVariants.Request.ListQuery.UpdatedAt? = nil,
        deletedAt: MedusaContracts3.Admin.ProductVariants.Request.ListQuery.DeletedAt? = nil,
        and: [[String: String]]? = nil,
        or: [[String: String]]? = nil,
        withDeleted: Bool? = nil,
        ean: MedusaContracts3.Admin.ProductVariants.Request.ListQuery.Ean? = nil,
        upc: MedusaContracts3.Admin.ProductVariants.Request.ListQuery.Upc? = nil,
        barcode: MedusaContracts3.Admin.ProductVariants.Request.ListQuery.Barcode? = nil,
        sku: MedusaContracts3.Admin.ProductVariants.Request.ListQuery.Sku? = nil
    ) async throws(Medusa.Failure) -> MedusaContracts3.Admin.ProductVariants.Reply.List {
        try await self.contract.admin.productVariants.list(
            MedusaContracts3.Admin.ProductVariants.Request.ListQuery(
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
}
