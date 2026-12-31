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

extension MedusaContracts4.Admin.Returns {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Receive: Receive.Interface, Sendable {
        public protocol Interface {
            var confirm: MedusaContracts4.Admin.Returns.Receive.Confirm { get }
            func create(
                id: String,
                _ query: MedusaContracts4.Admin.Returns.Receive.Request.CreateQuery,
                _ request: MedusaContracts4.Admin.Returns.Receive.Request.Create
            ) async throws(Medusa.Failure) -> Medusa.AdminOrderReturnResponse
            func delete(id: String) async throws(Medusa.Failure) -> MedusaContracts4.Admin.Returns.Receive.Reply.Delete
        }
    }
}

extension MedusaContracts4.Admin.Returns.Receive: HTTP.Interface {}

extension MedusaContracts4.Admin.Returns.Receive.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/returns"
        \.id
        "receive"
        HTTP.Query.form(MedusaContracts4.Admin.Returns.Receive.Request.CreateQuery.self)
        HTTP.Body.json(MedusaContracts4.Admin.Returns.Receive.Request.Create.self)
    }
}

extension MedusaContracts4.Admin.Returns.Receive.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "admin/returns"
        \.id
        "receive"
    }
}

extension MedusaContracts4.Admin.Returns.Receive {
    public enum Request {}
}

extension MedusaContracts4.Admin.Returns.Receive.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension MedusaContracts4.Admin.Returns.Receive.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var internalNote: String?
        public var description: String?
        public var metadata: JSON?

        public init(internalNote: String? = nil, description: String? = nil, metadata: JSON? = nil) {
            self.internalNote = internalNote
            self.description = description
            self.metadata = metadata
        }
    }
}

extension MedusaContracts4.Admin.Returns.Receive {
    public enum Reply {}
}

extension MedusaContracts4.Admin.Returns.Receive.Reply {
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
