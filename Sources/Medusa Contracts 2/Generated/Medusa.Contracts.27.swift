public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Medusa_Types
public import Medusa_Types_1
public import Medusa_Types_2

extension MedusaContracts2.Admin.Exchanges {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Request: Request.Interface, Sendable {
        public protocol Interface {
            func create(id: String, _ query: MedusaContracts2.Admin.Exchanges.Request.Request.CreateQuery) async throws(Medusa.Failure) -> Medusa.AdminExchangeRequestResponse
            func delete(id: String) async throws(Medusa.Failure) -> Medusa.AdminExchangeDeleteResponse
        }
    }
}

extension MedusaContracts2.Admin.Exchanges.Request: HTTP.Interface {}

extension MedusaContracts2.Admin.Exchanges.Request.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/exchanges"
        \.id
        "request"
        HTTP.Query.form(MedusaContracts2.Admin.Exchanges.Request.Request.CreateQuery.self)
    }
}

extension MedusaContracts2.Admin.Exchanges.Request.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "admin/exchanges"
        \.id
        "request"
    }
}

extension MedusaContracts2.Admin.Exchanges.Request {
    public enum Request {}
}

extension MedusaContracts2.Admin.Exchanges.Request.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}
