import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Medusa_Types
public import Medusa_Types_1
public import Medusa_Types_2

extension MedusaContracts2.Admin.Events {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Failed: Failed.Interface, Sendable {
        public protocol Interface {
            var discard: MedusaContracts2.Admin.Events.Failed.Discard { get }
            var retry: MedusaContracts2.Admin.Events.Failed.Retry { get }
            var payload: MedusaContracts2.Admin.Events.Failed.Payload { get }
            func list(_ query: MedusaContracts2.Admin.Events.Failed.Request.ListQuery) async throws(Medusa.Failure) -> MedusaContracts2.Admin.Events.Failed.Reply.List
            func get(id: String) async throws(Medusa.Failure) -> Medusa.AdminFailedEventResponse
        }
    }
}

extension MedusaContracts2.Admin.Events.Failed: HTTP.Interface {}

extension MedusaContracts2.Admin.Events.Failed.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/events/failed"
        HTTP.Query.form(MedusaContracts2.Admin.Events.Failed.Request.ListQuery.self)
    }
}

extension MedusaContracts2.Admin.Events.Failed.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/events/failed"
        \.id
    }
}

extension MedusaContracts2.Admin.Events.Failed {
    public enum Request {}
}

extension MedusaContracts2.Admin.Events.Failed.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Double?
        public var offset: Double?
        public var order: String?
        public var id: MedusaContracts2.Admin.Events.Failed.Request.ListQuery.Id?
        public var name: MedusaContracts2.Admin.Events.Failed.Request.ListQuery.Name?
        public var subscriberId: MedusaContracts2.Admin.Events.Failed.Request.ListQuery.SubscriberId?
        public var failedAt: MedusaContracts2.Admin.Events.Failed.Request.ListQuery.FailedAt?

        public init(
            limit: Double? = nil,
            offset: Double? = nil,
            order: String? = nil,
            id: MedusaContracts2.Admin.Events.Failed.Request.ListQuery.Id? = nil,
            name: MedusaContracts2.Admin.Events.Failed.Request.ListQuery.Name? = nil,
            subscriberId: MedusaContracts2.Admin.Events.Failed.Request.ListQuery.SubscriberId? = nil,
            failedAt: MedusaContracts2.Admin.Events.Failed.Request.ListQuery.FailedAt? = nil
        ) {
            self.limit = limit
            self.offset = offset
            self.order = order
            self.id = id
            self.name = name
            self.subscriberId = subscriberId
            self.failedAt = failedAt
        }
    }
}

extension MedusaContracts2.Admin.Events.Failed {
    public enum Reply {}
}

extension MedusaContracts2.Admin.Events.Failed.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var limit: Double
        public var offset: Double
        public var count: Double
        public var events: [Medusa.AdminFailedEvent]
        public var estimateCount: Double?

        public init(limit: Double, offset: Double, count: Double, events: [Medusa.AdminFailedEvent], estimateCount: Double? = nil) {
            self.limit = limit
            self.offset = offset
            self.count = count
            self.events = events
            self.estimateCount = estimateCount
        }
    }
}

extension MedusaContracts2.Admin.Events.Failed.Request.ListQuery.Id {
    public static var fields: Medusa.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Medusa.read(Form.Repeated(String.fields), node) { return .list(value) }
                if let value = Medusa.read(String.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .list(let value): try Form.Repeated(String.fields).serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension MedusaContracts2.Admin.Events.Failed.Request.ListQuery.Name {
    public static var fields: Medusa.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Medusa.read(Form.Repeated(String.fields), node) { return .list(value) }
                if let value = Medusa.read(String.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .list(let value): try Form.Repeated(String.fields).serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension MedusaContracts2.Admin.Events.Failed.Request.ListQuery.SubscriberId {
    public static var fields: Medusa.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Medusa.read(Form.Repeated(String.fields), node) { return .list(value) }
                if let value = Medusa.read(String.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .list(let value): try Form.Repeated(String.fields).serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension MedusaContracts2.Admin.Events.Failed.Request.ListQuery {
    public indirect enum Id: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts2.Admin.Events.Failed.Request.ListQuery {
    public indirect enum Name: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts2.Admin.Events.Failed.Request.ListQuery {
    public indirect enum SubscriberId: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts2.Admin.Events.Failed.Request.ListQuery {
    @Form(keys: .snake, arrays: .repeated)
    public struct FailedAt: Hashable, Sendable, Form.Coded {
        @Named("$gt")
        public var gt: String?
        @Named("$gte")
        public var gte: String?
        @Named("$lt")
        public var lt: String?
        @Named("$lte")
        public var lte: String?

        public init(gt: String? = nil, gte: String? = nil, lt: String? = nil, lte: String? = nil) {
            self.gt = gt
            self.gte = gte
            self.lt = lt
            self.lte = lte
        }
    }
}
