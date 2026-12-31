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
    public struct RecoveryCodes: RecoveryCodes.Interface, Sendable {
        public protocol Interface {
            func create(_ request: MedusaContracts.API.Auth.Mfa.RecoveryCodes.Request.Create) async throws(Medusa.Failure)
        }
    }
}

extension MedusaContracts.API.Auth.Mfa.RecoveryCodes: HTTP.Interface {}

extension MedusaContracts.API.Auth.Mfa.RecoveryCodes.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "auth/mfa/recovery-codes"
        HTTP.Body.json(MedusaContracts.API.Auth.Mfa.RecoveryCodes.Request.Create.self)
    }
}

extension MedusaContracts.API.Auth.Mfa.RecoveryCodes {
    public enum Request {}
}

extension MedusaContracts.API.Auth.Mfa.RecoveryCodes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var count: Double?

        public init(count: Double? = nil) {
            self.count = count
        }
    }
}

extension MedusaContracts.API.Auth {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Mfa: Mfa.Interface, Sendable {
        public protocol Interface {
            var challenges: MedusaContracts.API.Auth.Mfa.Challenges { get }
            var factors: MedusaContracts.API.Auth.Mfa.Factors { get }
            var recoveryCodes: MedusaContracts.API.Auth.Mfa.RecoveryCodes { get }
        }
    }
}

extension MedusaContracts.API.Auth.Mfa: HTTP.Interface {}
