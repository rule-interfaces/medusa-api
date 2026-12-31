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
public import Medusa_Types_1

extension MedusaContracts3.Admin.Products.Variants {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Images: Images.Interface, Sendable {
        public protocol Interface {
            var batch: MedusaContracts3.Admin.Products.Variants.Images.Batch { get }
            func get(
                id: String,
                variantId: String,
                _ query: MedusaContracts3.Admin.Products.Variants.Images.Request.GetQuery
            ) async throws(Medusa.Failure) -> MedusaContracts3.Admin.Products.Variants.Images.Reply.Get
        }
    }
}

extension MedusaContracts3.Admin.Products.Variants.Images: HTTP.Interface {}

extension MedusaContracts3.Admin.Products.Variants.Images.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/products"
        \.id
        "variants"
        \.variantId
        "images"
        HTTP.Query.form(MedusaContracts3.Admin.Products.Variants.Images.Request.GetQuery.self)
    }
}

extension MedusaContracts3.Admin.Products.Variants.Images {
    public enum Request {}
}

extension MedusaContracts3.Admin.Products.Variants.Images.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var limit: Double?
        public var offset: Double?
        public var order: String?
        public var withDeleted: Bool?
        public var fields: String?

        public init(limit: Double? = nil, offset: Double? = nil, order: String? = nil, withDeleted: Bool? = nil, fields: String? = nil) {
            self.limit = limit
            self.offset = offset
            self.order = order
            self.withDeleted = withDeleted
            self.fields = fields
        }
    }
}

extension MedusaContracts3.Admin.Products.Variants.Images {
    public enum Reply {}
}

extension MedusaContracts3.Admin.Products.Variants.Images.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var limit: Double
        public var offset: Double
        public var count: Double
        public var images: [Medusa.AdminProductImage]
        public var estimateCount: Double?

        public init(limit: Double, offset: Double, count: Double, images: [Medusa.AdminProductImage], estimateCount: Double? = nil) {
            self.limit = limit
            self.offset = offset
            self.count = count
            self.images = images
            self.estimateCount = estimateCount
        }
    }
}
