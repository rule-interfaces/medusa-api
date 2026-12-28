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
public import Medusa_Types_1

extension MedusaContracts2.Admin.Invites {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Accept: Accept.Interface, Sendable {
        public protocol Interface {
            func create(
                _ query: MedusaContracts2.Admin.Invites.Accept.Request.CreateQuery,
                _ request: MedusaContracts2.Admin.Invites.Accept.Request.Create
            ) async throws(Medusa.Failure) -> MedusaContracts2.Admin.Invites.Accept.Reply.Create
        }
    }
}

extension MedusaContracts2.Admin.Invites.Accept: HTTP.Interface {}

extension MedusaContracts2.Admin.Invites.Accept.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/invites/accept"
        HTTP.Query.form(MedusaContracts2.Admin.Invites.Accept.Request.CreateQuery.self)
        HTTP.Body.json(MedusaContracts2.Admin.Invites.Accept.Request.Create.self)
    }
}

extension MedusaContracts2.Admin.Invites.Accept {
    public enum Request {}
}

extension MedusaContracts2.Admin.Invites.Accept.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var token: String
        public var fields: String?

        public init(token: String, fields: String? = nil) {
            self.token = token
            self.fields = fields
        }
    }
}

extension MedusaContracts2.Admin.Invites.Accept.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var email: Coder::Coder.Text<Email::Email.Address>?
        public var firstName: String?
        public var lastName: String?

        public init(email: Coder::Coder.Text<Email::Email.Address>? = nil, firstName: String? = nil, lastName: String? = nil) {
            self.email = email
            self.firstName = firstName
            self.lastName = lastName
        }
    }
}

extension MedusaContracts2.Admin.Invites.Accept {
    public enum Reply {}
}

extension MedusaContracts2.Admin.Invites.Accept.Reply {
    public enum Create: Hashable, Sendable, JSON.Coded {
        indirect case user(MedusaContracts2.Admin.Invites.Accept.Reply.Create.User)
        indirect case message(MedusaContracts2.Admin.Invites.Accept.Reply.Create.Message)
        case other(JSON)
    }
}

extension MedusaContracts2.Admin.Invites.Accept.Reply.Create {
    public static var coder: Medusa.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Medusa.has(json, ["user"]) { return .user(try MedusaContracts2.Admin.Invites.Accept.Reply.Create.User.coder.parse(json: json)) }
                if json.isObject && Medusa.has(json, ["message"]) { return .message(try MedusaContracts2.Admin.Invites.Accept.Reply.Create.Message.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .user(let value): try MedusaContracts2.Admin.Invites.Accept.Reply.Create.User.coder.json(value)
                case .message(let value): try MedusaContracts2.Admin.Invites.Accept.Reply.Create.Message.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension MedusaContracts2.Admin.Invites.Accept.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct User: Hashable, Sendable, JSON.Coded {
        public var user: Medusa.AdminUser

        public init(user: Medusa.AdminUser) {
            self.user = user
        }
    }
}

extension MedusaContracts2.Admin.Invites.Accept.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Message: Hashable, Sendable, JSON.Coded {
        public var message: String

        public init(message: String) {
            self.message = message
        }
    }
}
