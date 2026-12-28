public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Medusa_Types
public import Medusa_Types_1

extension MedusaContracts4.Admin.Products.Variants.Images {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Batch: Batch.Interface, Sendable {
        public protocol Interface {
            func create(
                id: String,
                variantId: String,
                _ request: MedusaContracts4.Admin.Products.Variants.Images.Batch.Request.Create
            ) async throws(Medusa.Failure) -> Medusa.AdminBatchVariantImagesResponse
        }
    }
}

extension MedusaContracts4.Admin.Products.Variants.Images.Batch: HTTP.Interface {}

extension MedusaContracts4.Admin.Products.Variants.Images.Batch.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/products"
        \.id
        "variants"
        \.variantId
        "images/batch"
        HTTP.Body.json(MedusaContracts4.Admin.Products.Variants.Images.Batch.Request.Create.self)
    }
}

extension MedusaContracts4.Admin.Products.Variants.Images.Batch {
    public enum Request {}
}

extension MedusaContracts4.Admin.Products.Variants.Images.Batch.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var add: [String]?
        public var remove: [String]?

        public init(add: [String]? = nil, remove: [String]? = nil) {
            self.add = add
            self.remove = remove
        }
    }
}
