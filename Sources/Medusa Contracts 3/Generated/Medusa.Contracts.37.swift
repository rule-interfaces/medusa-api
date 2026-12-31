public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Medusa_Types
public import Medusa_Types_2

extension MedusaContracts3.Admin.Products.Variants {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct InventoryItems: InventoryItems.Interface, Sendable {
        public protocol Interface {
            var batch: MedusaContracts3.Admin.Products.Variants.InventoryItems.Batch { get }
            func create(
                id: String,
                variantId: String,
                _ query: MedusaContracts3.Admin.Products.Variants.InventoryItems.Request.CreateQuery,
                _ request: MedusaContracts3.Admin.Products.Variants.InventoryItems.Request.Create
            ) async throws(Medusa.Failure) -> Medusa.AdminProductVariantResponse
            func update(
                id: String,
                variantId: String,
                inventoryItemId: String,
                _ query: MedusaContracts3.Admin.Products.Variants.InventoryItems.Request.UpdateQuery,
                _ request: MedusaContracts3.Admin.Products.Variants.InventoryItems.Request.Update
            ) async throws(Medusa.Failure) -> Medusa.AdminProductVariantResponse
            func delete(
                id: String,
                variantId: String,
                inventoryItemId: String,
                _ query: MedusaContracts3.Admin.Products.Variants.InventoryItems.Request.DeleteQuery
            ) async throws(Medusa.Failure) -> Medusa.AdminProductVariantInventoryLinkDeleteResponse
        }
    }
}

extension MedusaContracts3.Admin.Products.Variants.InventoryItems: HTTP.Interface {}

extension MedusaContracts3.Admin.Products.Variants.InventoryItems.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/products"
        \.id
        "variants"
        \.variantId
        "inventory-items"
        HTTP.Query.form(MedusaContracts3.Admin.Products.Variants.InventoryItems.Request.CreateQuery.self)
        HTTP.Body.json(MedusaContracts3.Admin.Products.Variants.InventoryItems.Request.Create.self)
    }
}

extension MedusaContracts3.Admin.Products.Variants.InventoryItems.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/products"
        \.id
        "variants"
        \.variantId
        "inventory-items"
        \.inventoryItemId
        HTTP.Query.form(MedusaContracts3.Admin.Products.Variants.InventoryItems.Request.UpdateQuery.self)
        HTTP.Body.json(MedusaContracts3.Admin.Products.Variants.InventoryItems.Request.Update.self)
    }
}

extension MedusaContracts3.Admin.Products.Variants.InventoryItems.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "admin/products"
        \.id
        "variants"
        \.variantId
        "inventory-items"
        \.inventoryItemId
        HTTP.Query.form(MedusaContracts3.Admin.Products.Variants.InventoryItems.Request.DeleteQuery.self)
    }
}

extension MedusaContracts3.Admin.Products.Variants.InventoryItems {
    public enum Request {}
}

extension MedusaContracts3.Admin.Products.Variants.InventoryItems.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension MedusaContracts3.Admin.Products.Variants.InventoryItems.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var requiredQuantity: Double
        public var inventoryItemId: String

        public init(requiredQuantity: Double, inventoryItemId: String) {
            self.requiredQuantity = requiredQuantity
            self.inventoryItemId = inventoryItemId
        }
    }
}

extension MedusaContracts3.Admin.Products.Variants.InventoryItems.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension MedusaContracts3.Admin.Products.Variants.InventoryItems.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var requiredQuantity: Double

        public init(requiredQuantity: Double) {
            self.requiredQuantity = requiredQuantity
        }
    }
}

extension MedusaContracts3.Admin.Products.Variants.InventoryItems.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}
