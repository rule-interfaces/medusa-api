public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Medusa_Types
public import Medusa_Types_1

extension MedusaContracts5.Admin.Views {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Entities: Entities.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Medusa.Failure) -> Medusa.AdminEntityListResponse
        }
    }
}

extension MedusaContracts5.Admin.Views.Entities: HTTP.Interface {}

extension MedusaContracts5.Admin.Views.Entities.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/views/entities"
    }
}
