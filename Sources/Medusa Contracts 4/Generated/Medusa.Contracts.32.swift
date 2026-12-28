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

extension MedusaContracts4.Admin.Returns.Receive {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Confirm: Confirm.Interface, Sendable {
        public protocol Interface {
            func create(
                id: String,
                _ query: MedusaContracts4.Admin.Returns.Receive.Confirm.Request.CreateQuery,
                _ request: MedusaContracts4.Admin.Returns.Receive.Confirm.Request.Create
            ) async throws(Medusa.Failure) -> Medusa.AdminReturnPreviewResponse
        }
    }
}

extension MedusaContracts4.Admin.Returns.Receive.Confirm: HTTP.Interface {}

extension MedusaContracts4.Admin.Returns.Receive.Confirm.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/returns"
        \.id
        "receive/confirm"
        HTTP.Query.form(MedusaContracts4.Admin.Returns.Receive.Confirm.Request.CreateQuery.self)
        HTTP.Body.json(MedusaContracts4.Admin.Returns.Receive.Confirm.Request.Create.self)
    }
}

extension MedusaContracts4.Admin.Returns.Receive.Confirm {
    public enum Request {}
}

extension MedusaContracts4.Admin.Returns.Receive.Confirm.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension MedusaContracts4.Admin.Returns.Receive.Confirm.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var noNotification: Bool?

        public init(noNotification: Bool? = nil) {
            self.noNotification = noNotification
        }
    }
}
