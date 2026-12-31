public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Medusa_Types
public import Medusa_Types_1

extension MedusaContracts3.Admin {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Plugins: Plugins.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Medusa.Failure) -> Medusa.AdminPluginsListResponse
        }
    }
}

extension MedusaContracts3.Admin.Plugins: HTTP.Interface {}

extension MedusaContracts3.Admin.Plugins.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/plugins"
    }
}
