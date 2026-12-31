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
public import Medusa_Types_2

extension MedusaContracts3.Admin.Orders.Transfer {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Cancel: Cancel.Interface, Sendable {
        public protocol Interface {
            func create(id: String, _ query: MedusaContracts3.Admin.Orders.Transfer.Cancel.Request.CreateQuery) async throws(Medusa.Failure) -> Medusa.AdminOrderResponse
        }
    }
}

extension MedusaContracts3.Admin.Orders.Transfer.Cancel: HTTP.Interface {}

extension MedusaContracts3.Admin.Orders.Transfer.Cancel.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/orders"
        \.id
        "transfer/cancel"
        HTTP.Query.form(MedusaContracts3.Admin.Orders.Transfer.Cancel.Request.CreateQuery.self)
    }
}

extension MedusaContracts3.Admin.Orders.Transfer.Cancel {
    public enum Request {}
}

extension MedusaContracts3.Admin.Orders.Transfer.Cancel.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?
        public var version: Double?

        public init(fields: String? = nil, version: Double? = nil) {
            self.fields = fields
            self.version = version
        }
    }
}
