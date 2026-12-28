public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Medusa_Types

extension MedusaContracts.API.Auth.Mfa {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Factors: Factors.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Medusa.Failure)
            func create(_ request: MedusaContracts.API.Auth.Mfa.Factors.Request.Create) async throws(Medusa.Failure)
            func delete(id: String, _ request: MedusaContracts.API.Auth.Mfa.Factors.Request.Delete) async throws(Medusa.Failure)
            func verify(id: String, _ request: MedusaContracts.API.Auth.Mfa.Factors.Request.Verify) async throws(Medusa.Failure)
        }
    }
}

extension MedusaContracts.API.Auth.Mfa.Factors: HTTP.Interface {}

extension MedusaContracts.API.Auth.Mfa.Factors.Get: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "auth/mfa/factors"
    }
}

extension MedusaContracts.API.Auth.Mfa.Factors.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "auth/mfa/factors"
        HTTP.Body.json(MedusaContracts.API.Auth.Mfa.Factors.Request.Create.self)
    }
}

extension MedusaContracts.API.Auth.Mfa.Factors.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "auth/mfa/factors"
        \.id
        HTTP.Body.json(MedusaContracts.API.Auth.Mfa.Factors.Request.Delete.self)
    }
}

extension MedusaContracts.API.Auth.Mfa.Factors.Verify: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "auth/mfa/factors"
        \.id
        "verify"
        HTTP.Body.json(MedusaContracts.API.Auth.Mfa.Factors.Request.Verify.self)
    }
}

extension MedusaContracts.API.Auth.Mfa.Factors {
    public enum Request {}
}

extension MedusaContracts.API.Auth.Mfa.Factors.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var provider: String
        public var label: String?
        public var issuer: String?
        public var metadata: JSON?

        public init(provider: String, label: String? = nil, issuer: String? = nil, metadata: JSON? = nil) {
            self.provider = provider
            self.label = label
            self.issuer = issuer
            self.metadata = metadata
        }
    }
}

extension MedusaContracts.API.Auth.Mfa.Factors.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var method: String?
        public var code: String?

        public init(method: String? = nil, code: String? = nil) {
            self.method = method
            self.code = code
        }
    }
}

extension MedusaContracts.API.Auth.Mfa.Factors.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Verify: Hashable, Sendable, JSON.Coded {
        public var code: String

        public init(code: String) {
            self.code = code
        }
    }
}
