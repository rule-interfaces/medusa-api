public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Medusa_Types

extension MedusaContracts.API.Auth {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Session: Session.Interface, Sendable {
        public protocol Interface {
            func create() async throws(Medusa.Failure) -> MedusaContracts.API.Auth.Session.Reply.Create
            func delete() async throws(Medusa.Failure) -> MedusaContracts.API.Auth.Session.Reply.Delete
        }
    }
}

extension MedusaContracts.API.Auth.Session: HTTP.Interface {}

extension MedusaContracts.API.Auth.Session.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "auth/session"
    }
}

extension MedusaContracts.API.Auth.Session.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "auth/session"
    }
}

extension MedusaContracts.API.Auth.Session {
    public enum Reply {}
}

extension MedusaContracts.API.Auth.Session.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var user: MedusaContracts.API.Auth.Session.Reply.Create.User

        public init(user: MedusaContracts.API.Auth.Session.Reply.Create.User) {
            self.user = user
        }
    }
}

extension MedusaContracts.API.Auth.Session.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var success: Bool

        public init(success: Bool) {
            self.success = success
        }
    }
}

extension MedusaContracts.API.Auth.Session.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct User: Hashable, Sendable, JSON.Coded {
        public var actorId: String
        public var actorType: String
        public var authIdentityId: String
        public var appMetadata: JSON
        public var authProvider: String?
        public var userMetadata: JSON?
        public var mfaEnabled: Bool?

        public init(actorId: String, actorType: String, authIdentityId: String, appMetadata: JSON, authProvider: String? = nil, userMetadata: JSON? = nil, mfaEnabled: Bool? = nil) {
            self.actorId = actorId
            self.actorType = actorType
            self.authIdentityId = authIdentityId
            self.appMetadata = appMetadata
            self.authProvider = authProvider
            self.userMetadata = userMetadata
            self.mfaEnabled = mfaEnabled
        }
    }
}
