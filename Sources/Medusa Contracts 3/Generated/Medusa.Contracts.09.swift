public import Coder
public import Email
import Email_Form
import Email_JSON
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

extension MedusaContracts3.Admin.Orders.Transfer {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Guest: Guest.Interface, Sendable {
        public protocol Interface {
            func create(
                id: String,
                _ query: MedusaContracts3.Admin.Orders.Transfer.Guest.Request.CreateQuery,
                _ request: MedusaContracts3.Admin.Orders.Transfer.Guest.Request.Create
            ) async throws(Medusa.Failure) -> Medusa.AdminOrderResponse
        }
    }
}

extension MedusaContracts3.Admin.Orders.Transfer.Guest: HTTP.Interface {}

extension MedusaContracts3.Admin.Orders.Transfer.Guest.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/orders"
        \.id
        "transfer/guest"
        HTTP.Query.form(MedusaContracts3.Admin.Orders.Transfer.Guest.Request.CreateQuery.self)
        HTTP.Body.json(MedusaContracts3.Admin.Orders.Transfer.Guest.Request.Create.self)
    }
}

extension MedusaContracts3.Admin.Orders.Transfer.Guest {
    public enum Request {}
}

extension MedusaContracts3.Admin.Orders.Transfer.Guest.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var version: Double?
        public var fields: String?

        public init(version: Double? = nil, fields: String? = nil) {
            self.version = version
            self.fields = fields
        }
    }
}

extension MedusaContracts3.Admin.Orders.Transfer.Guest.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var email: Coder::Coder.Text<Email::Email.Address>
        public var internalNote: String?
        public var description: String?

        public init(email: Coder::Coder.Text<Email::Email.Address>, internalNote: String? = nil, description: String? = nil) {
            self.email = email
            self.internalNote = internalNote
            self.description = description
        }
    }
}
