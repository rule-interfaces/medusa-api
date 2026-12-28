public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Medusa_Types
public import Medusa_Types_1

extension MedusaContracts2.Admin.Events.Failed {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Discard: Discard.Interface, Sendable {
        public protocol Interface {
            func create(_ request: MedusaContracts2.Admin.Events.Failed.Discard.Request.Create) async throws(Medusa.Failure) -> Medusa.AdminDiscardFailedEventsResponse
        }
    }
}

extension MedusaContracts2.Admin.Events.Failed.Discard: HTTP.Interface {}

extension MedusaContracts2.Admin.Events.Failed.Discard.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/events/failed/discard"
        HTTP.Body.json(MedusaContracts2.Admin.Events.Failed.Discard.Request.Create.self)
    }
}

extension MedusaContracts2.Admin.Events.Failed.Discard {
    public enum Request {}
}

extension MedusaContracts2.Admin.Events.Failed.Discard.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var ids: [String]

        public init(ids: [String]) {
            self.ids = ids
        }
    }
}
