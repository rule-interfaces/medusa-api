public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Medusa_Types
public import Medusa_Types_1

extension MedusaContracts2.Admin.Events.Delivered {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Payload: Payload.Interface, Sendable {
        public protocol Interface {
            func get(id: String) async throws(Medusa.Failure) -> Medusa.AdminDeliveredEventPayloadResponse
        }
    }
}

extension MedusaContracts2.Admin.Events.Delivered.Payload: HTTP.Interface {}

extension MedusaContracts2.Admin.Events.Delivered.Payload.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/events/delivered"
        \.id
        "payload"
    }
}
