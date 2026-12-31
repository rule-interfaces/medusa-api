public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
import IETF_RFC_9110
public import Interface
public import Medusa_Types

extension MedusaContracts.API.Auth {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Verification: Verification.Interface, Sendable {
        public protocol Interface {
            var confirm: MedusaContracts.API.Auth.Verification.Confirm { get }
            var request: MedusaContracts.API.Auth.Verification.Request { get }
        }
    }
}

extension MedusaContracts.API.Auth.Verification: HTTP.Interface {}

extension MedusaContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Auth: Auth.Interface, Sendable {
        public protocol Interface {
            var mfa: MedusaContracts.API.Auth.Mfa { get }
            var session: MedusaContracts.API.Auth.Session { get }
            var token: MedusaContracts.API.Auth.Token { get }
            var user: MedusaContracts.API.Auth.User { get }
            var customer: MedusaContracts.API.Auth.Customer { get }
            var verification: MedusaContracts.API.Auth.Verification { get }
            func userAuthProvider(authProvider: String) async throws(Medusa.Failure)
        }
    }
}

extension MedusaContracts.API.Auth: HTTP.Interface {}

extension MedusaContracts.API.Auth.UserAuthProvider: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Segments.Except("auth/customer/{}", "auth/user/{}")
        "auth"
        \.authProvider
        "user"
    }
}
