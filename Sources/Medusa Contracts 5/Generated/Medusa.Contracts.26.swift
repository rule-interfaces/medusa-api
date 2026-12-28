public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Medusa_Types
public import Medusa_Types_1

extension MedusaContracts5.Admin.Users {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AuthProviders: AuthProviders.Interface, Sendable {
        public protocol Interface {
            func get(id: String) async throws(Medusa.Failure) -> Medusa.AdminUserAuthProvidersResponse
        }
    }
}

extension MedusaContracts5.Admin.Users.AuthProviders: HTTP.Interface {}

extension MedusaContracts5.Admin.Users.AuthProviders.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/users"
        \.id
        "auth-providers"
    }
}
