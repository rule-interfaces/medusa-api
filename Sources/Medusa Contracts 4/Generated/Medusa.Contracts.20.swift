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

extension MedusaContracts4.Admin.Returns {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Request: Request.Interface, Sendable {
        public protocol Interface {
            func create(
                id: String,
                _ query: MedusaContracts4.Admin.Returns.Request.Request.CreateQuery,
                _ request: MedusaContracts4.Admin.Returns.Request.Request.Create
            ) async throws(Medusa.Failure) -> Medusa.AdminReturnPreviewResponse
            func delete(id: String) async throws(Medusa.Failure) -> MedusaContracts4.Admin.Returns.Request.Reply.Delete
        }
    }
}

extension MedusaContracts4.Admin.Returns.Request: HTTP.Interface {}

extension MedusaContracts4.Admin.Returns.Request.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/returns"
        \.id
        "request"
        HTTP.Query.form(MedusaContracts4.Admin.Returns.Request.Request.CreateQuery.self)
        HTTP.Body.json(MedusaContracts4.Admin.Returns.Request.Request.Create.self)
    }
}

extension MedusaContracts4.Admin.Returns.Request.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "admin/returns"
        \.id
        "request"
    }
}

extension MedusaContracts4.Admin.Returns.Request {
    public enum Request {}
}

extension MedusaContracts4.Admin.Returns.Request.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension MedusaContracts4.Admin.Returns.Request.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var noNotification: Bool?

        public init(noNotification: Bool? = nil) {
            self.noNotification = noNotification
        }
    }
}

extension MedusaContracts4.Admin.Returns.Request {
    public enum Reply {}
}

extension MedusaContracts4.Admin.Returns.Request.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var object: String
        public var deleted: Bool

        public init(id: String, object: String, deleted: Bool) {
            self.id = id
            self.object = object
            self.deleted = deleted
        }
    }
}
