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

extension MedusaContracts5.Admin.Users {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Me: Me.Interface, Sendable {
        public protocol Interface {
            func get(_ query: MedusaContracts5.Admin.Users.Me.Request.GetQuery) async throws(Medusa.Failure) -> Medusa.AdminUserResponse
            func update(_ request: MedusaContracts5.Admin.Users.Me.Request.Update) async throws(Medusa.Failure) -> Medusa.AdminUserResponse
        }
    }
}

extension MedusaContracts5.Admin.Users.Me: HTTP.Interface {}

extension MedusaContracts5.Admin.Users.Me.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/users/me"
        HTTP.Query.form(MedusaContracts5.Admin.Users.Me.Request.GetQuery.self)
    }
}

extension MedusaContracts5.Admin.Users.Me.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/users/me"
        HTTP.Body.json(MedusaContracts5.Admin.Users.Me.Request.Update.self)
    }
}

extension MedusaContracts5.Admin.Users.Me {
    public enum Request {}
}

extension MedusaContracts5.Admin.Users.Me.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension MedusaContracts5.Admin.Users.Me.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var firstName: String?
        public var lastName: String?
        public var avatarUrl: String?
        public var metadata: JSON?

        public init(firstName: String? = nil, lastName: String? = nil, avatarUrl: String? = nil, metadata: JSON? = nil) {
            self.firstName = firstName
            self.lastName = lastName
            self.avatarUrl = avatarUrl
            self.metadata = metadata
        }
    }
}
