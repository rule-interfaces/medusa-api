public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Medusa_Types
public import Medusa_Types_1

extension MedusaContracts2.Admin.Events.Failed.Retry {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Preview: Preview.Interface, Sendable {
        public protocol Interface {
            func create(_ request: MedusaContracts2.Admin.Events.Failed.Retry.Preview.Request.CreateBody) async throws(Medusa.Failure) -> Medusa.AdminRetryFailedEventsPreviewResponse
        }
    }
}

extension MedusaContracts2.Admin.Events.Failed.Retry.Preview: HTTP.Interface {}

extension MedusaContracts2.Admin.Events.Failed.Retry.Preview.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/events/failed/retry/preview"
        HTTP.Body.json(MedusaContracts2.Admin.Events.Failed.Retry.Preview.Request.CreateBody.self)
    }
}

extension MedusaContracts2.Admin.Events.Failed.Retry.Preview {
    public enum Request {}
}

extension MedusaContracts2.Admin.Events.Failed.Retry.Preview.Request {
    public enum CreateBody: Hashable, Sendable, JSON.Coded {
        indirect case filters(MedusaContracts2.Admin.Events.Failed.Retry.Preview.Request.CreateBody.Filters)
        indirect case all(MedusaContracts2.Admin.Events.Failed.Retry.Preview.Request.CreateBody.All)
        case other(JSON)
    }
}

extension MedusaContracts2.Admin.Events.Failed.Retry.Preview.Request.CreateBody {
    public static var coder: Medusa.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Medusa.has(json, ["filters"]) { return .filters(try MedusaContracts2.Admin.Events.Failed.Retry.Preview.Request.CreateBody.Filters.coder.parse(json: json)) }
                if json.isObject && Medusa.has(json, ["all"]) { return .all(try MedusaContracts2.Admin.Events.Failed.Retry.Preview.Request.CreateBody.All.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .filters(let value): try MedusaContracts2.Admin.Events.Failed.Retry.Preview.Request.CreateBody.Filters.coder.json(value)
                case .all(let value): try MedusaContracts2.Admin.Events.Failed.Retry.Preview.Request.CreateBody.All.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension MedusaContracts2.Admin.Events.Failed.Retry.Preview.Request.CreateBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Filters: Hashable, Sendable, JSON.Coded {
        public var filters: Medusa.AdminFailedEventFilters

        public init(filters: Medusa.AdminFailedEventFilters) {
            self.filters = filters
        }
    }
}

extension MedusaContracts2.Admin.Events.Failed.Retry.Preview.Request.CreateBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct All: Hashable, Sendable, JSON.Coded {
        public var all: Bool

        public init(all: Bool) {
            self.all = all
        }
    }
}
