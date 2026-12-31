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

extension MedusaContracts3.Admin.Products {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Batch: Batch.Interface, Sendable {
        public protocol Interface {
            func create(
                _ query: MedusaContracts3.Admin.Products.Batch.Request.CreateQuery,
                _ request: MedusaContracts3.Admin.Products.Batch.Request.Create
            ) async throws(Medusa.Failure) -> Medusa.AdminBatchProductResponse
        }
    }
}

extension MedusaContracts3.Admin.Products.Batch: HTTP.Interface {}

extension MedusaContracts3.Admin.Products.Batch.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/products/batch"
        HTTP.Query.form(MedusaContracts3.Admin.Products.Batch.Request.CreateQuery.self)
        HTTP.Body.json(MedusaContracts3.Admin.Products.Batch.Request.Create.self)
    }
}

extension MedusaContracts3.Admin.Products.Batch {
    public enum Request {}
}

extension MedusaContracts3.Admin.Products.Batch.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension MedusaContracts3.Admin.Products.Batch.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var create: [Medusa.AdminCreateProduct]?
        public var update: [Medusa.AdminBatchUpdateProduct]?
        public var delete: [String]?

        public init(create: [Medusa.AdminCreateProduct]? = nil, update: [Medusa.AdminBatchUpdateProduct]? = nil, delete: [String]? = nil) {
            self.create = create
            self.update = update
            self.delete = delete
        }
    }
}
