public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Medusa_Types
public import Medusa_Types_1

extension MedusaContracts2.Admin.Index {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Details: Details.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Medusa.Failure) -> Medusa.AdminIndexDetailsResponse
        }
    }
}

extension MedusaContracts2.Admin.Index.Details: HTTP.Interface {}

extension MedusaContracts2.Admin.Index.Details.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/index/details"
    }
}
