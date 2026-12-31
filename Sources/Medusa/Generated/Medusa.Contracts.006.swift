public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Medusa_Types
public import Medusa_Types_2

extension MedusaContracts.API.Auth.Token {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Refresh: Refresh.Interface, Sendable {
        public protocol Interface {
            func create() async throws(Medusa.Failure) -> Medusa.AuthResponse
        }
    }
}

extension MedusaContracts.API.Auth.Token.Refresh: HTTP.Interface {}

extension MedusaContracts.API.Auth.Token.Refresh.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "auth/token/refresh"
    }
}

extension MedusaContracts.API.Auth {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Token: Token.Interface, Sendable {
        public protocol Interface {
            var refresh: MedusaContracts.API.Auth.Token.Refresh { get }
        }
    }
}

extension MedusaContracts.API.Auth.Token: HTTP.Interface {}

extension MedusaContracts.API.Auth.User {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Providers: Providers.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Medusa.Failure) -> Medusa.AuthProvidersListResponse
        }
    }
}

extension MedusaContracts.API.Auth.User.Providers: HTTP.Interface {}

extension MedusaContracts.API.Auth.User.Providers.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "auth/user/providers"
    }
}
