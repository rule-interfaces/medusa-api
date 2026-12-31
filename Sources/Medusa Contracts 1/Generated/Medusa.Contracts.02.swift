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

extension MedusaContracts1.Admin {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AuditLogs: AuditLogs.Interface, Sendable {
        public protocol Interface {
            func list(_ query: MedusaContracts1.Admin.AuditLogs.Request.ListQuery) async throws(Medusa.Failure) -> MedusaContracts1.Admin.AuditLogs.Reply.List
            func get(id: String, _ query: MedusaContracts1.Admin.AuditLogs.Request.GetQuery) async throws(Medusa.Failure) -> Medusa.AdminAuditLogResponse
        }
    }
}

extension MedusaContracts1.Admin.AuditLogs: HTTP.Interface {}

extension MedusaContracts1.Admin.AuditLogs.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/audit-logs"
        HTTP.Query.form(MedusaContracts1.Admin.AuditLogs.Request.ListQuery.self)
    }
}

extension MedusaContracts1.Admin.AuditLogs.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/audit-logs"
        \.id
        HTTP.Query.form(MedusaContracts1.Admin.AuditLogs.Request.GetQuery.self)
    }
}

extension MedusaContracts1.Admin.AuditLogs {
    public enum Request {}
}

extension MedusaContracts1.Admin.AuditLogs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var id: MedusaContracts1.Admin.AuditLogs.Request.ListQuery.Id?
        public var actorType: MedusaContracts1.Admin.AuditLogs.Request.ListQuery.ActorType?
        public var actorId: MedusaContracts1.Admin.AuditLogs.Request.ListQuery.ActorId?
        public var action: MedusaContracts1.Admin.AuditLogs.Request.ListQuery.Action?
        public var resourceType: MedusaContracts1.Admin.AuditLogs.Request.ListQuery.ResourceType?
        public var resourceId: MedusaContracts1.Admin.AuditLogs.Request.ListQuery.ResourceId?
        public var outcome: MedusaContracts1.Admin.AuditLogs.Request.ListQuery.Outcome?
        public var q: String?
        public var limit: Double?
        public var offset: Double?
        public var order: String?
        public var startedAt: MedusaContracts1.Admin.AuditLogs.Request.ListQuery.StartedAt?
        public var fields: String?

        public init(
            id: MedusaContracts1.Admin.AuditLogs.Request.ListQuery.Id? = nil,
            actorType: MedusaContracts1.Admin.AuditLogs.Request.ListQuery.ActorType? = nil,
            actorId: MedusaContracts1.Admin.AuditLogs.Request.ListQuery.ActorId? = nil,
            action: MedusaContracts1.Admin.AuditLogs.Request.ListQuery.Action? = nil,
            resourceType: MedusaContracts1.Admin.AuditLogs.Request.ListQuery.ResourceType? = nil,
            resourceId: MedusaContracts1.Admin.AuditLogs.Request.ListQuery.ResourceId? = nil,
            outcome: MedusaContracts1.Admin.AuditLogs.Request.ListQuery.Outcome? = nil,
            q: String? = nil,
            limit: Double? = nil,
            offset: Double? = nil,
            order: String? = nil,
            startedAt: MedusaContracts1.Admin.AuditLogs.Request.ListQuery.StartedAt? = nil,
            fields: String? = nil
        ) {
            self.id = id
            self.actorType = actorType
            self.actorId = actorId
            self.action = action
            self.resourceType = resourceType
            self.resourceId = resourceId
            self.outcome = outcome
            self.q = q
            self.limit = limit
            self.offset = offset
            self.order = order
            self.startedAt = startedAt
            self.fields = fields
        }
    }
}

extension MedusaContracts1.Admin.AuditLogs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension MedusaContracts1.Admin.AuditLogs {
    public enum Reply {}
}

extension MedusaContracts1.Admin.AuditLogs.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var limit: Double
        public var offset: Double
        public var count: Double
        public var auditLogs: [Medusa.AdminAuditLog]
        public var estimateCount: Double?

        public init(limit: Double, offset: Double, count: Double, auditLogs: [Medusa.AdminAuditLog], estimateCount: Double? = nil) {
            self.limit = limit
            self.offset = offset
            self.count = count
            self.auditLogs = auditLogs
            self.estimateCount = estimateCount
        }
    }
}

extension MedusaContracts1.Admin.AuditLogs.Request.ListQuery.Id {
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

extension MedusaContracts1.Admin.AuditLogs.Request.ListQuery.ActorType {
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

extension MedusaContracts1.Admin.AuditLogs.Request.ListQuery.ActorId {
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

extension MedusaContracts1.Admin.AuditLogs.Request.ListQuery.Action {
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

extension MedusaContracts1.Admin.AuditLogs.Request.ListQuery.ResourceType {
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

extension MedusaContracts1.Admin.AuditLogs.Request.ListQuery.ResourceId {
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

extension MedusaContracts1.Admin.AuditLogs.Request.ListQuery.Outcome.Choice {
    public var description: String { rawValue }
}

extension MedusaContracts1.Admin.AuditLogs.Request.ListQuery.Outcome.List {
    public var description: String { rawValue }
}

extension MedusaContracts1.Admin.AuditLogs.Request.ListQuery.Outcome {
    public static var fields: Medusa.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Medusa.read(MedusaContracts1.Admin.AuditLogs.Request.ListQuery.Outcome.Choice.fields, node) { return .choice(value) }
                if let value = Medusa.read(Form.Repeated(MedusaContracts1.Admin.AuditLogs.Request.ListQuery.Outcome.List.fields), node) { return .list(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .choice(let value): try MedusaContracts1.Admin.AuditLogs.Request.ListQuery.Outcome.Choice.fields.serialize(value, into: &node)
                case .list(let value): try Form.Repeated(MedusaContracts1.Admin.AuditLogs.Request.ListQuery.Outcome.List.fields).serialize(value, into: &node)
                }
            }
        )
    }
}

extension MedusaContracts1.Admin.AuditLogs.Request.ListQuery.Outcome {
    public enum Choice: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case succeeded
        case denied
        case failed
    }
}

extension MedusaContracts1.Admin.AuditLogs.Request.ListQuery.Outcome {
    public enum List: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case succeeded
        case denied
        case failed
    }
}

extension MedusaContracts1.Admin.AuditLogs.Request.ListQuery {
    public indirect enum Id: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts1.Admin.AuditLogs.Request.ListQuery {
    public indirect enum ActorType: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts1.Admin.AuditLogs.Request.ListQuery {
    public indirect enum ActorId: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts1.Admin.AuditLogs.Request.ListQuery {
    public indirect enum Action: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts1.Admin.AuditLogs.Request.ListQuery {
    public indirect enum ResourceType: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts1.Admin.AuditLogs.Request.ListQuery {
    public indirect enum ResourceId: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts1.Admin.AuditLogs.Request.ListQuery {
    public indirect enum Outcome: Hashable, Sendable, Form.Coded {
        case choice(MedusaContracts1.Admin.AuditLogs.Request.ListQuery.Outcome.Choice)
        case list([MedusaContracts1.Admin.AuditLogs.Request.ListQuery.Outcome.List])
    }
}

extension MedusaContracts1.Admin.AuditLogs.Request.ListQuery {
    @Form(keys: .snake, arrays: .repeated)
    public struct StartedAt: Hashable, Sendable, Form.Coded {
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
