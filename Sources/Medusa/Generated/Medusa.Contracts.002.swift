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
    public struct Challenges: Challenges.Interface, Sendable {
        public protocol Interface {
            func verify(id: String, _ request: MedusaContracts.API.Auth.Mfa.Challenges.Request.Verify) async throws(Medusa.Failure)
        }
    }
}

extension MedusaContracts.API.Auth.Mfa.Challenges: HTTP.Interface {}

extension MedusaContracts.API.Auth.Mfa.Challenges.Verify: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "auth/mfa/challenges"
        \.id
        "verify"
        HTTP.Body.json(MedusaContracts.API.Auth.Mfa.Challenges.Request.Verify.self)
    }
}

extension MedusaContracts.API.Auth.Mfa.Challenges {
    public enum Request {}
}

extension MedusaContracts.API.Auth.Mfa.Challenges.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Verify: Hashable, Sendable, JSON.Coded {
        public var method: String
        public var code: String

        public init(method: String, code: String) {
            self.method = method
            self.code = code
        }
    }
}
