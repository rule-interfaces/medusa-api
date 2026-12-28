public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Medusa_Types

extension MedusaContracts.API.Auth.Customer.Emailpass.Verification {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Confirm: Confirm.Interface, Sendable {
        public protocol Interface {
            func create(_ request: MedusaContracts.API.Auth.Customer.Emailpass.Verification.Confirm.Request.Create) async throws(Medusa.Failure)
        }
    }
}

extension MedusaContracts.API.Auth.Customer.Emailpass.Verification.Confirm: HTTP.Interface {}

extension MedusaContracts.API.Auth.Customer.Emailpass.Verification.Confirm.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "auth/customer/emailpass/verification/confirm"
        HTTP.Body.json(MedusaContracts.API.Auth.Customer.Emailpass.Verification.Confirm.Request.Create.self)
    }
}

extension MedusaContracts.API.Auth.Customer.Emailpass.Verification.Confirm {
    public enum Request {}
}

extension MedusaContracts.API.Auth.Customer.Emailpass.Verification.Confirm.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var token: String

        public init(token: String) {
            self.token = token
        }
    }
}
