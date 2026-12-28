public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Medusa_Types
public import Medusa_Types_1

extension MedusaContracts4.Admin.Products.Images.Variants {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Batch: Batch.Interface, Sendable {
        public protocol Interface {
            func create(
                id: String,
                imageId: String,
                _ request: MedusaContracts4.Admin.Products.Images.Variants.Batch.Request.Create
            ) async throws(Medusa.Failure) -> Medusa.AdminBatchImageVariantResponse
        }
    }
}

extension MedusaContracts4.Admin.Products.Images.Variants.Batch: HTTP.Interface {}

extension MedusaContracts4.Admin.Products.Images.Variants.Batch.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/products"
        \.id
        "images"
        \.imageId
        "variants/batch"
        HTTP.Body.json(MedusaContracts4.Admin.Products.Images.Variants.Batch.Request.Create.self)
    }
}

extension MedusaContracts4.Admin.Products.Images.Variants.Batch {
    public enum Request {}
}

extension MedusaContracts4.Admin.Products.Images.Variants.Batch.Request {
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
