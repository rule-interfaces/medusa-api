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
    public struct Subscribers: Subscribers.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Medusa.Failure) -> Medusa.AdminEventSubscriberListResponse
        }
    }
}

extension MedusaContracts2.Admin.Events.Subscribers: HTTP.Interface {}

extension MedusaContracts2.Admin.Events.Subscribers.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/events/subscribers"
    }
}
