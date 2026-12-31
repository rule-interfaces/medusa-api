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
    public struct User: User.Interface, Sendable {
        public protocol Interface {
            var providers: MedusaContracts.API.Auth.User.Providers { get }
            func authenticate(authProvider: String, _ request: JSON) async throws(Medusa.Failure) -> MedusaContracts.API.Auth.User.Reply.Authenticate
            func callback(authProvider: String) async throws(Medusa.Failure) -> Medusa.AuthResponse
            func register(authProvider: String, _ request: JSON) async throws(Medusa.Failure) -> Medusa.AuthResponse
            func resetPassword(authProvider: String, _ request: MedusaContracts.API.Auth.User.Request.ResetPassword) async throws(Medusa.Failure) -> String
            func update(authProvider: String, _ request: JSON) async throws(Medusa.Failure) -> MedusaContracts.API.Auth.User.Reply.Update
        }
    }
}

extension MedusaContracts.API.Auth.User: HTTP.Interface {}

extension MedusaContracts.API.Auth.User.Authenticate: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "auth/user"
        \.authProvider
        HTTP.Body.json(JSON.self)
    }
}

extension MedusaContracts.API.Auth.User.Callback: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "auth/user"
        \.authProvider
        "callback"
    }
}

extension MedusaContracts.API.Auth.User.Register: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "auth/user"
        \.authProvider
        "register"
        HTTP.Body.json(JSON.self)
    }
}

extension MedusaContracts.API.Auth.User.ResetPassword: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "auth/user"
        \.authProvider
        "reset-password"
        HTTP.Body.json(MedusaContracts.API.Auth.User.Request.ResetPassword.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Text, Medusa.Failure.Refusal> {
        .init(HTTP.Reply.Text(), or: Medusa.Failure.refusal)
    }
}

extension MedusaContracts.API.Auth.User.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "auth/user"
        \.authProvider
        "update"
        HTTP.Body.json(JSON.self)
    }
}

extension MedusaContracts.API.Auth.User {
    public enum Request {}
}

extension MedusaContracts.API.Auth.User.Request {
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

extension MedusaContracts.API.Auth.User {
    public enum Reply {}
}

extension MedusaContracts.API.Auth.User.Reply {
    public enum Authenticate: Hashable, Sendable, JSON.Coded {
        indirect case authResponse(Medusa.AuthResponse)
        indirect case authCallbackResponse(Medusa.AuthCallbackResponse)
        case other(JSON)
    }
}

extension MedusaContracts.API.Auth.User.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var success: Bool

        public init(success: Bool) {
            self.success = success
        }
    }
}

extension MedusaContracts.API.Auth.User.Reply.Authenticate {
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
