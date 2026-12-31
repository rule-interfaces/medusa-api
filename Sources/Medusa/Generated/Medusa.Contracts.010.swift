public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Medusa_Types
public import Medusa_Types_1
public import Medusa_Types_2

extension MedusaContracts.API.Auth {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Customer: Customer.Interface, Sendable {
        public protocol Interface {
            var emailpass: MedusaContracts.API.Auth.Customer.Emailpass { get }
            var providers: MedusaContracts.API.Auth.Customer.Providers { get }
            func authenticate(authProvider: String, _ request: JSON) async throws(Medusa.Failure) -> MedusaContracts.API.Auth.Customer.Reply.Authenticate
            func callback(authProvider: String) async throws(Medusa.Failure) -> Medusa.AuthResponse
            func register(authProvider: String, _ request: JSON) async throws(Medusa.Failure) -> Medusa.AuthResponse
            func resetPassword(authProvider: String, _ request: MedusaContracts.API.Auth.Customer.Request.ResetPassword) async throws(Medusa.Failure) -> String
            func update(authProvider: String, _ request: JSON) async throws(Medusa.Failure) -> MedusaContracts.API.Auth.Customer.Reply.Update
        }
    }
}

extension MedusaContracts.API.Auth.Customer: HTTP.Interface {}

extension MedusaContracts.API.Auth.Customer.Authenticate: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "auth/customer"
        \.authProvider
        HTTP.Body.json(JSON.self)
    }
}

extension MedusaContracts.API.Auth.Customer.Callback: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "auth/customer"
        \.authProvider
        "callback"
    }
}

extension MedusaContracts.API.Auth.Customer.Register: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "auth/customer"
        \.authProvider
        "register"
        HTTP.Body.json(JSON.self)
    }
}

extension MedusaContracts.API.Auth.Customer.ResetPassword: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "auth/customer"
        \.authProvider
        "reset-password"
        HTTP.Body.json(MedusaContracts.API.Auth.Customer.Request.ResetPassword.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Text, Medusa.Failure.Refusal> {
        .init(HTTP.Reply.Text(), or: Medusa.Failure.refusal)
    }
}

extension MedusaContracts.API.Auth.Customer.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "auth/customer"
        \.authProvider
        "update"
        HTTP.Body.json(JSON.self)
    }
}

extension MedusaContracts.API.Auth.Customer {
    public enum Request {}
}

extension MedusaContracts.API.Auth.Customer.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResetPassword: Hashable, Sendable, JSON.Coded {
        public var identifier: String
        public var metadata: JSON?

        public init(identifier: String, metadata: JSON? = nil) {
            self.identifier = identifier
            self.metadata = metadata
        }
    }
}

extension MedusaContracts.API.Auth.Customer {
    public enum Reply {}
}

extension MedusaContracts.API.Auth.Customer.Reply {
    public enum Authenticate: Hashable, Sendable, JSON.Coded {
        indirect case authResponse(Medusa.AuthResponse)
        indirect case authCallbackResponse(Medusa.AuthCallbackResponse)
        case other(JSON)
    }
}

extension MedusaContracts.API.Auth.Customer.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var success: Bool

        public init(success: Bool) {
            self.success = success
        }
    }
}

extension MedusaContracts.API.Auth.Customer.Reply.Authenticate {
    public static var coder: Medusa.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Medusa.has(json, ["token"]) { return .authResponse(try Medusa.AuthResponse.coder.parse(json: json)) }
                if json.isObject && Medusa.has(json, ["location"]) { return .authCallbackResponse(try Medusa.AuthCallbackResponse.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .authResponse(let value): try Medusa.AuthResponse.coder.json(value)
                case .authCallbackResponse(let value): try Medusa.AuthCallbackResponse.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
