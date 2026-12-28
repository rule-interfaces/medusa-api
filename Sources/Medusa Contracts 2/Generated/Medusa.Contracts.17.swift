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

extension MedusaContracts2.Admin.Events {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Queue: Queue.Interface, Sendable {
        public protocol Interface {
            func list(_ query: MedusaContracts2.Admin.Events.Queue.Request.ListQuery) async throws(Medusa.Failure) -> MedusaContracts2.Admin.Events.Queue.Reply.List
        }
    }
}

extension MedusaContracts2.Admin.Events.Queue: HTTP.Interface {}

extension MedusaContracts2.Admin.Events.Queue.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/events/queue"
        HTTP.Query.form(MedusaContracts2.Admin.Events.Queue.Request.ListQuery.self)
    }
}

extension MedusaContracts2.Admin.Events.Queue {
    public enum Request {}
}

extension MedusaContracts2.Admin.Events.Queue.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Double?
        public var offset: Double?
        public var name: MedusaContracts2.Admin.Events.Queue.Request.ListQuery.Name?
        public var state: MedusaContracts2.Admin.Events.Queue.Request.ListQuery.State?
        public var orderingKey: MedusaContracts2.Admin.Events.Queue.Request.ListQuery.OrderingKey?

        public init(
            limit: Double? = nil,
            offset: Double? = nil,
            name: MedusaContracts2.Admin.Events.Queue.Request.ListQuery.Name? = nil,
            state: MedusaContracts2.Admin.Events.Queue.Request.ListQuery.State? = nil,
            orderingKey: MedusaContracts2.Admin.Events.Queue.Request.ListQuery.OrderingKey? = nil
        ) {
            self.limit = limit
            self.offset = offset
            self.name = name
            self.state = state
            self.orderingKey = orderingKey
        }
    }
}

extension MedusaContracts2.Admin.Events.Queue {
    public enum Reply {}
}

extension MedusaContracts2.Admin.Events.Queue.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var limit: Double
        public var offset: Double
        public var count: Double
        public var events: [Medusa.AdminQueuedEvent]
        public var estimateCount: Double?

        public init(limit: Double, offset: Double, count: Double, events: [Medusa.AdminQueuedEvent], estimateCount: Double? = nil) {
            self.limit = limit
            self.offset = offset
            self.count = count
            self.events = events
            self.estimateCount = estimateCount
        }
    }
}

extension MedusaContracts2.Admin.Events.Queue.Request.ListQuery.Name {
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

extension MedusaContracts2.Admin.Events.Queue.Request.ListQuery.State.Choice {
    public var description: String { rawValue }
}

extension MedusaContracts2.Admin.Events.Queue.Request.ListQuery.State.List {
    public var description: String { rawValue }
}

extension MedusaContracts2.Admin.Events.Queue.Request.ListQuery.State {
    public static var fields: Medusa.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Medusa.read(MedusaContracts2.Admin.Events.Queue.Request.ListQuery.State.Choice.fields, node) { return .choice(value) }
                if let value = Medusa.read(Form.Repeated(MedusaContracts2.Admin.Events.Queue.Request.ListQuery.State.List.fields), node) { return .list(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .choice(let value): try MedusaContracts2.Admin.Events.Queue.Request.ListQuery.State.Choice.fields.serialize(value, into: &node)
                case .list(let value): try Form.Repeated(MedusaContracts2.Admin.Events.Queue.Request.ListQuery.State.List.fields).serialize(value, into: &node)
                }
            }
        )
    }
}

extension MedusaContracts2.Admin.Events.Queue.Request.ListQuery.State {
    public enum Choice: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ready
        case delivering
        case retrying
        case scheduled
        case blocked
        case held
    }
}

extension MedusaContracts2.Admin.Events.Queue.Request.ListQuery.State {
    public enum List: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ready
        case delivering
        case retrying
        case scheduled
        case blocked
        case held
    }
}

extension MedusaContracts2.Admin.Events.Queue.Request.ListQuery.OrderingKey {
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

extension MedusaContracts2.Admin.Events.Queue.Request.ListQuery {
    public indirect enum Name: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts2.Admin.Events.Queue.Request.ListQuery {
    public indirect enum State: Hashable, Sendable, Form.Coded {
        case choice(MedusaContracts2.Admin.Events.Queue.Request.ListQuery.State.Choice)
        case list([MedusaContracts2.Admin.Events.Queue.Request.ListQuery.State.List])
    }
}

extension MedusaContracts2.Admin.Events.Queue.Request.ListQuery {
    public indirect enum OrderingKey: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}
