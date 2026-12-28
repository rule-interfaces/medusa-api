public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Medusa_Types
public import Medusa_Types_1

extension MedusaContracts4.Admin.Products.Variants.InventoryItems {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Batch: Batch.Interface, Sendable {
        public protocol Interface {
            func create(
                id: String,
                _ request: MedusaContracts4.Admin.Products.Variants.InventoryItems.Batch.Request.Create
            ) async throws(Medusa.Failure) -> Medusa.AdminProductVariantInventoryBatchResponse
        }
    }
}

extension MedusaContracts4.Admin.Products.Variants.InventoryItems.Batch: HTTP.Interface {}

extension MedusaContracts4.Admin.Products.Variants.InventoryItems.Batch.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/products"
        \.id
        "variants/inventory-items/batch"
        HTTP.Body.json(MedusaContracts4.Admin.Products.Variants.InventoryItems.Batch.Request.Create.self)
    }
}

extension MedusaContracts4.Admin.Products.Variants.InventoryItems.Batch {
    public enum Request {}
}

extension MedusaContracts4.Admin.Products.Variants.InventoryItems.Batch.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var create: [Medusa.AdminBatchCreateVariantInventoryItem]?
        public var update: [Medusa.AdminBatchUpdateVariantInventoryItem]?
        public var delete: [Medusa.AdminBatchDeleteVariantInventoryItem]?

        public init(
            create: [Medusa.AdminBatchCreateVariantInventoryItem]? = nil,
            update: [Medusa.AdminBatchUpdateVariantInventoryItem]? = nil,
            delete: [Medusa.AdminBatchDeleteVariantInventoryItem]? = nil
        ) {
            self.create = create
            self.update = update
            self.delete = delete
        }
    }
}
