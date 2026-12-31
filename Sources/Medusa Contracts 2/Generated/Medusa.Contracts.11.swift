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
    public struct Delivered: Delivered.Interface, Sendable {
        public protocol Interface {
            var payload: MedusaContracts2.Admin.Events.Delivered.Payload { get }
            func list(_ query: MedusaContracts2.Admin.Events.Delivered.Request.ListQuery) async throws(Medusa.Failure) -> MedusaContracts2.Admin.Events.Delivered.Reply.List
            func get(id: String) async throws(Medusa.Failure) -> Medusa.AdminDeliveredEventResponse
        }
    }
}

extension MedusaContracts2.Admin.Events.Delivered: HTTP.Interface {}

extension MedusaContracts2.Admin.Events.Delivered.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/events/delivered"
        HTTP.Query.form(MedusaContracts2.Admin.Events.Delivered.Request.ListQuery.self)
    }
}

extension MedusaContracts2.Admin.Events.Delivered.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/events/delivered"
        \.id
    }
}

extension MedusaContracts2.Admin.Events.Delivered {
    public enum Request {}
}

extension MedusaContracts2.Admin.Events.Delivered.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Double?
        public var offset: Double?
        public var id: MedusaContracts2.Admin.Events.Delivered.Request.ListQuery.Id?
        public var name: MedusaContracts2.Admin.Events.Delivered.Request.ListQuery.Name?
        public var subscriberId: MedusaContracts2.Admin.Events.Delivered.Request.ListQuery.SubscriberId?
        public var order: String?
        public var deliveredAt: MedusaContracts2.Admin.Events.Delivered.Request.ListQuery.DeliveredAt?

        public init(
            limit: Double? = nil,
            offset: Double? = nil,
            id: MedusaContracts2.Admin.Events.Delivered.Request.ListQuery.Id? = nil,
            name: MedusaContracts2.Admin.Events.Delivered.Request.ListQuery.Name? = nil,
            subscriberId: MedusaContracts2.Admin.Events.Delivered.Request.ListQuery.SubscriberId? = nil,
            order: String? = nil,
            deliveredAt: MedusaContracts2.Admin.Events.Delivered.Request.ListQuery.DeliveredAt? = nil
        ) {
            self.limit = limit
            self.offset = offset
            self.id = id
            self.name = name
            self.subscriberId = subscriberId
            self.order = order
            self.deliveredAt = deliveredAt
        }
    }
}

extension MedusaContracts2.Admin.Events.Delivered {
    public enum Reply {}
}

extension MedusaContracts2.Admin.Events.Delivered.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var limit: Double
        public var offset: Double
        public var count: Double
        public var events: [Medusa.AdminDeliveredEvent]
        public var estimateCount: Double?

        public init(limit: Double, offset: Double, count: Double, events: [Medusa.AdminDeliveredEvent], estimateCount: Double? = nil) {
            self.limit = limit
            self.offset = offset
            self.count = count
            self.events = events
            self.estimateCount = estimateCount
        }
    }
}

extension MedusaContracts2.Admin.Events.Delivered.Request.ListQuery.Id {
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

extension MedusaContracts2.Admin.Events.Delivered.Request.ListQuery.Name {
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

extension MedusaContracts2.Admin.Events.Delivered.Request.ListQuery.SubscriberId {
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

extension MedusaContracts2.Admin.Events.Delivered.Request.ListQuery {
    public indirect enum Id: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts2.Admin.Events.Delivered.Request.ListQuery {
    public indirect enum Name: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts2.Admin.Events.Delivered.Request.ListQuery {
    public indirect enum SubscriberId: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts2.Admin.Events.Delivered.Request.ListQuery {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeliveredAt: Hashable, Sendable, Form.Coded {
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
