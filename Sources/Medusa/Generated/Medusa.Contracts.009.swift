public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Medusa_Types
public import Medusa_Types_2

extension MedusaContracts.API.Auth.Customer.Emailpass {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Verification: Verification.Interface, Sendable {
        public protocol Interface {
            var confirm: MedusaContracts.API.Auth.Customer.Emailpass.Verification.Confirm { get }
        }
    }
}

extension MedusaContracts.API.Auth.Customer.Emailpass.Verification: HTTP.Interface {}

extension MedusaContracts.API.Auth.Customer {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Emailpass: Emailpass.Interface, Sendable {
        public protocol Interface {
            var verification: MedusaContracts.API.Auth.Customer.Emailpass.Verification { get }
        }
    }
}

extension MedusaContracts.API.Auth.Customer.Emailpass: HTTP.Interface {}

extension MedusaContracts.API.Auth.Customer {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Providers: Providers.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Medusa.Failure) -> Medusa.AuthProvidersListResponse
        }
    }
}

extension MedusaContracts.API.Auth.Customer.Providers: HTTP.Interface {}

extension MedusaContracts.API.Auth.Customer.Providers.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "auth/customer/providers"
    }
}
