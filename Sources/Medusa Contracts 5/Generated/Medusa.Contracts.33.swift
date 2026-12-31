import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Medusa_Types
public import Medusa_Types_2

extension MedusaContracts5.Admin {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct WorkflowsExecutions: WorkflowsExecutions.Interface, Sendable {
        public protocol Interface {
            var compensation: MedusaContracts5.Admin.WorkflowsExecutions.Compensation { get }
            var steps: MedusaContracts5.Admin.WorkflowsExecutions.Steps { get }
            var subscribe: MedusaContracts5.Admin.WorkflowsExecutions.Subscribe { get }
            func list(_ query: MedusaContracts5.Admin.WorkflowsExecutions.Request.ListQuery) async throws(Medusa.Failure) -> MedusaContracts5.Admin.WorkflowsExecutions.Reply.List
            func get(id: String, _ query: MedusaContracts5.Admin.WorkflowsExecutions.Request.GetIdQuery) async throws(Medusa.Failure) -> Medusa.AdminWorkflowExecutionResponse
            func cancel(
                workflowId: String,
                _ request: MedusaContracts5.Admin.WorkflowsExecutions.Request.Cancel
            ) async throws(Medusa.Failure) -> MedusaContracts5.Admin.WorkflowsExecutions.Reply.Cancel
            func run(workflowId: String, _ request: MedusaContracts5.Admin.WorkflowsExecutions.Request.Run) async throws(Medusa.Failure) -> MedusaContracts5.Admin.WorkflowsExecutions.Reply.Run
            func get(
                workflowId: String,
                transactionId: String,
                _ query: MedusaContracts5.Admin.WorkflowsExecutions.Request.GetWorkflowIdQuery
            ) async throws(Medusa.Failure) -> Medusa.AdminWorkflowExecutionResponse
        }
    }
}

extension MedusaContracts5.Admin.WorkflowsExecutions: HTTP.Interface {}

extension MedusaContracts5.Admin.WorkflowsExecutions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/workflows-executions"
        HTTP.Query.form(MedusaContracts5.Admin.WorkflowsExecutions.Request.ListQuery.self)
    }
}

extension MedusaContracts5.Admin.WorkflowsExecutions.GetId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/workflows-executions"
        \.id
        HTTP.Query.form(MedusaContracts5.Admin.WorkflowsExecutions.Request.GetIdQuery.self)
    }
}

extension MedusaContracts5.Admin.WorkflowsExecutions.Cancel: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/workflows-executions"
        \.workflowId
        "cancel"
        HTTP.Body.json(MedusaContracts5.Admin.WorkflowsExecutions.Request.Cancel.self)
    }
}

extension MedusaContracts5.Admin.WorkflowsExecutions.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/workflows-executions"
        \.workflowId
        "run"
        HTTP.Body.json(MedusaContracts5.Admin.WorkflowsExecutions.Request.Run.self)
    }
}

extension MedusaContracts5.Admin.WorkflowsExecutions.GetWorkflowId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("admin/workflows-executions/{}/subscribe")
        "admin/workflows-executions"
        \.workflowId
        \.transactionId
        HTTP.Query.form(MedusaContracts5.Admin.WorkflowsExecutions.Request.GetWorkflowIdQuery.self)
    }
}

extension MedusaContracts5.Admin.WorkflowsExecutions {
    public enum Request {}
}

extension MedusaContracts5.Admin.WorkflowsExecutions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?
        public var offset: Double?
        public var limit: Double?
        public var order: String?
        public var transactionId: MedusaContracts5.Admin.WorkflowsExecutions.Request.ListQuery.TransactionId?
        public var workflowId: MedusaContracts5.Admin.WorkflowsExecutions.Request.ListQuery.WorkflowId?
        public var q: String?
        public var withDeleted: Bool?
        public var state: MedusaContracts5.Admin.WorkflowsExecutions.Request.ListQuery.State?
        public var createdAt: MedusaContracts5.Admin.WorkflowsExecutions.Request.ListQuery.CreatedAt?
        public var status: MedusaContracts5.Admin.WorkflowsExecutions.Request.ListQuery.Status?
        public var parentRunId: String?

        public init(
            fields: String? = nil,
            offset: Double? = nil,
            limit: Double? = nil,
            order: String? = nil,
            transactionId: MedusaContracts5.Admin.WorkflowsExecutions.Request.ListQuery.TransactionId? = nil,
            workflowId: MedusaContracts5.Admin.WorkflowsExecutions.Request.ListQuery.WorkflowId? = nil,
            q: String? = nil,
            withDeleted: Bool? = nil,
            state: MedusaContracts5.Admin.WorkflowsExecutions.Request.ListQuery.State? = nil,
            createdAt: MedusaContracts5.Admin.WorkflowsExecutions.Request.ListQuery.CreatedAt? = nil,
            status: MedusaContracts5.Admin.WorkflowsExecutions.Request.ListQuery.Status? = nil,
            parentRunId: String? = nil
        ) {
            self.fields = fields
            self.offset = offset
            self.limit = limit
            self.order = order
            self.transactionId = transactionId
            self.workflowId = workflowId
            self.q = q
            self.withDeleted = withDeleted
            self.state = state
            self.createdAt = createdAt
            self.status = status
            self.parentRunId = parentRunId
        }
    }
}

extension MedusaContracts5.Admin.WorkflowsExecutions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetIdQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension MedusaContracts5.Admin.WorkflowsExecutions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Cancel: Hashable, Sendable, JSON.Coded {
        public var transactionId: String

        public init(transactionId: String) {
            self.transactionId = transactionId
        }
    }
}

extension MedusaContracts5.Admin.WorkflowsExecutions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Run: Hashable, Sendable, JSON.Coded {
        public var input: JSON?
        public var transactionId: String?

        public init(input: JSON? = nil, transactionId: String? = nil) {
            self.input = input
            self.transactionId = transactionId
        }
    }
}

extension MedusaContracts5.Admin.WorkflowsExecutions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetWorkflowIdQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension MedusaContracts5.Admin.WorkflowsExecutions {
    public enum Reply {}
}

extension MedusaContracts5.Admin.WorkflowsExecutions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var limit: Double
        public var offset: Double
        public var count: Double
        public var workflowExecutions: [Medusa.AdminWorkflowExecution]

        public init(limit: Double, offset: Double, count: Double, workflowExecutions: [Medusa.AdminWorkflowExecution]) {
            self.limit = limit
            self.offset = offset
            self.count = count
            self.workflowExecutions = workflowExecutions
        }
    }
}

extension MedusaContracts5.Admin.WorkflowsExecutions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Cancel: Hashable, Sendable, JSON.Coded {
        public var acknowledgement: MedusaContracts5.Admin.WorkflowsExecutions.Reply.Cancel.Acknowledgement

        public init(acknowledgement: MedusaContracts5.Admin.WorkflowsExecutions.Reply.Cancel.Acknowledgement) {
            self.acknowledgement = acknowledgement
        }
    }
}

extension MedusaContracts5.Admin.WorkflowsExecutions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Run: Hashable, Sendable, JSON.Coded {
        public var acknowledgement: MedusaContracts5.Admin.WorkflowsExecutions.Reply.Run.Acknowledgement

        public init(acknowledgement: MedusaContracts5.Admin.WorkflowsExecutions.Reply.Run.Acknowledgement) {
            self.acknowledgement = acknowledgement
        }
    }
}

extension MedusaContracts5.Admin.WorkflowsExecutions.Request.ListQuery.TransactionId {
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

extension MedusaContracts5.Admin.WorkflowsExecutions.Request.ListQuery.WorkflowId {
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

extension MedusaContracts5.Admin.WorkflowsExecutions.Request.ListQuery.State {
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

extension MedusaContracts5.Admin.WorkflowsExecutions.Request.ListQuery.CreatedAt.Eq {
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

extension MedusaContracts5.Admin.WorkflowsExecutions.Request.ListQuery.CreatedAt.Not {
    public static var fields: Medusa.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Medusa.read(Form.Dictionary(String.fields), node) { return .not(value) }
                if let value = Medusa.read(Form.Repeated(String.fields), node) { return .list(value) }
                if let value = Medusa.read(String.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 3 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .not(let value): try Form.Dictionary(String.fields).serialize(value, into: &node)
                case .list(let value): try Form.Repeated(String.fields).serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension MedusaContracts5.Admin.WorkflowsExecutions.Request.ListQuery.CreatedAt {
    public indirect enum Eq: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts5.Admin.WorkflowsExecutions.Request.ListQuery.CreatedAt {
    public indirect enum Not: Hashable, Sendable, Form.Coded {
        case text(String)
        case not([String: String])
        case list([String])
    }
}

extension MedusaContracts5.Admin.WorkflowsExecutions.Request.ListQuery.Status.Choice {
    public var description: String { rawValue }
}

extension MedusaContracts5.Admin.WorkflowsExecutions.Request.ListQuery.Status.List {
    public var description: String { rawValue }
}

extension MedusaContracts5.Admin.WorkflowsExecutions.Request.ListQuery.Status {
    public static var fields: Medusa.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Medusa.read(MedusaContracts5.Admin.WorkflowsExecutions.Request.ListQuery.Status.Choice.fields, node) { return .choice(value) }
                if let value = Medusa.read(Form.Repeated(MedusaContracts5.Admin.WorkflowsExecutions.Request.ListQuery.Status.List.fields), node) { return .list(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .choice(let value): try MedusaContracts5.Admin.WorkflowsExecutions.Request.ListQuery.Status.Choice.fields.serialize(value, into: &node)
                case .list(let value): try Form.Repeated(MedusaContracts5.Admin.WorkflowsExecutions.Request.ListQuery.Status.List.fields).serialize(value, into: &node)
                }
            }
        )
    }
}

extension MedusaContracts5.Admin.WorkflowsExecutions.Request.ListQuery.Status {
    public enum Choice: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pending
        case running
        case waiting
        case compensating
        case succeeded
        case compensated
        case cancelled
        case failed
    }
}

extension MedusaContracts5.Admin.WorkflowsExecutions.Request.ListQuery.Status {
    public enum List: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pending
        case running
        case waiting
        case compensating
        case succeeded
        case compensated
        case cancelled
        case failed
    }
}

extension MedusaContracts5.Admin.WorkflowsExecutions.Request.ListQuery {
    public indirect enum TransactionId: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts5.Admin.WorkflowsExecutions.Request.ListQuery {
    public indirect enum WorkflowId: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts5.Admin.WorkflowsExecutions.Request.ListQuery {
    public indirect enum State: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts5.Admin.WorkflowsExecutions.Request.ListQuery {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreatedAt: Hashable, Sendable, Form.Coded {
        @Named("$and")
        public var and: [[String: String]]?
        @Named("$or")
        public var or: [[String: String]]?
        @Named("$eq")
        public var eq: MedusaContracts5.Admin.WorkflowsExecutions.Request.ListQuery.CreatedAt.Eq?
        @Named("$ne")
        public var ne: String?
        @Named("$in")
        public var `in`: [String]?
        @Named("$nin")
        public var nin: [String]?
        @Named("$not")
        public var not: MedusaContracts5.Admin.WorkflowsExecutions.Request.ListQuery.CreatedAt.Not?
        @Named("$gt")
        public var gt: String?
        @Named("$gte")
        public var gte: String?
        @Named("$lt")
        public var lt: String?
        @Named("$lte")
        public var lte: String?
        @Named("$like")
        public var like: String?
        @Named("$re")
        public var re: String?
        @Named("$ilike")
        public var ilike: String?
        @Named("$fulltext")
        public var fulltext: String?
        @Named("$overlap")
        public var overlap: [String]?
        @Named("$contains")
        public var contains: [String]?
        @Named("$contained")
        public var contained: [String]?
        @Named("$exists")
        public var exists: Bool?

        public init(
            and: [[String: String]]? = nil,
            or: [[String: String]]? = nil,
            eq: MedusaContracts5.Admin.WorkflowsExecutions.Request.ListQuery.CreatedAt.Eq? = nil,
            ne: String? = nil,
            in: [String]? = nil,
            nin: [String]? = nil,
            not: MedusaContracts5.Admin.WorkflowsExecutions.Request.ListQuery.CreatedAt.Not? = nil,
            gt: String? = nil,
            gte: String? = nil,
            lt: String? = nil,
            lte: String? = nil,
            like: String? = nil,
            re: String? = nil,
            ilike: String? = nil,
            fulltext: String? = nil,
            overlap: [String]? = nil,
            contains: [String]? = nil,
            contained: [String]? = nil,
            exists: Bool? = nil
        ) {
            self.and = and
            self.or = or
            self.eq = eq
            self.ne = ne
            self.`in` = `in`
            self.nin = nin
            self.not = not
            self.gt = gt
            self.gte = gte
            self.lt = lt
            self.lte = lte
            self.like = like
            self.re = re
            self.ilike = ilike
            self.fulltext = fulltext
            self.overlap = overlap
            self.contains = contains
            self.contained = contained
            self.exists = exists
        }
    }
}

extension MedusaContracts5.Admin.WorkflowsExecutions.Request.ListQuery {
    public indirect enum Status: Hashable, Sendable, Form.Coded {
        case choice(MedusaContracts5.Admin.WorkflowsExecutions.Request.ListQuery.Status.Choice)
        case list([MedusaContracts5.Admin.WorkflowsExecutions.Request.ListQuery.Status.List])
    }
}

extension MedusaContracts5.Admin.WorkflowsExecutions.Reply.Cancel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Acknowledgement: Hashable, Sendable, JSON.Coded {
        @Named("workflowId")
        public var workflowId: String
        @Named("transactionId")
        public var transactionId: String
        @Named("hasFinished")
        public var hasFinished: Bool
        @Named("hasFailed")
        public var hasFailed: Bool
        @Named("parentStepIdempotencyKey")
        public var parentStepIdempotencyKey: String?

        public init(workflowId: String, transactionId: String, hasFinished: Bool, hasFailed: Bool, parentStepIdempotencyKey: String? = nil) {
            self.workflowId = workflowId
            self.transactionId = transactionId
            self.hasFinished = hasFinished
            self.hasFailed = hasFailed
            self.parentStepIdempotencyKey = parentStepIdempotencyKey
        }
    }
}

extension MedusaContracts5.Admin.WorkflowsExecutions.Reply.Run {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Acknowledgement: Hashable, Sendable, JSON.Coded {
        @Named("workflowId")
        public var workflowId: String
        @Named("transactionId")
        public var transactionId: String
        @Named("hasFinished")
        public var hasFinished: Bool
        @Named("hasFailed")
        public var hasFailed: Bool
        @Named("parentStepIdempotencyKey")
        public var parentStepIdempotencyKey: String?

        public init(workflowId: String, transactionId: String, hasFinished: Bool, hasFailed: Bool, parentStepIdempotencyKey: String? = nil) {
            self.workflowId = workflowId
            self.transactionId = transactionId
            self.hasFinished = hasFinished
            self.hasFailed = hasFailed
            self.parentStepIdempotencyKey = parentStepIdempotencyKey
        }
    }
}
