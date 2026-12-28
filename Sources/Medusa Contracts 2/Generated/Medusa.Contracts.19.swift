public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Medusa_Types
public import Medusa_Types_1

extension MedusaContracts2.Admin.Events {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Summary: Summary.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Medusa.Failure) -> Medusa.AdminEventSummaryResponse
        }
    }
}

extension MedusaContracts2.Admin.Events.Summary: HTTP.Interface {}

extension MedusaContracts2.Admin.Events.Summary.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/events/summary"
    }
}
