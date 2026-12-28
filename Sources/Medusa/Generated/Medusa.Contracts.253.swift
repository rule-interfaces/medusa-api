import Medusa_Contracts_4
public import Medusa_Types
public import Medusa_Types_1

extension Medusa.Path.Admin.Product.Variants.InventoryItems {
    public struct Batch: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Admin.Product.Variants.InventoryItems {
    public var batch: Medusa.Path.Admin.Product.Variants.InventoryItems.Batch { .init(contract: contract, id: id) }
}

extension Medusa.Path.Admin.Product.Variants.InventoryItems.Batch {
    public func create(
        create: [Medusa.AdminBatchCreateVariantInventoryItem]? = nil,
        update: [Medusa.AdminBatchUpdateVariantInventoryItem]? = nil,
        delete: [Medusa.AdminBatchDeleteVariantInventoryItem]? = nil
    ) async throws(Medusa.Failure) -> Medusa.AdminProductVariantInventoryBatchResponse {
        try await self.contract.admin.products.variants.inventoryItems.batch.create(
            id: self.id,
            MedusaContracts4.Admin.Products.Variants.InventoryItems.Batch.Request.Create(create: create, update: update, delete: delete)
        )
    }
}
