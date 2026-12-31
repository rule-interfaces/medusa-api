import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Medusa_Types
public import Medusa_Types_2

extension MedusaContracts.API.Store {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Orders: Orders.Interface, Sendable {
        public protocol Interface {
            var transfer: MedusaContracts.API.Store.Orders.Transfer { get }
            func list(
                _ query: MedusaContracts.API.Store.Orders.Request.ListQuery,
                _ headers: MedusaContracts.API.Store.Orders.Request.ListHeaders
            ) async throws(Medusa.Failure) -> MedusaContracts.API.Store.Orders.Reply.List
            func get(
                id: String,
                _ query: MedusaContracts.API.Store.Orders.Request.GetQuery,
                _ headers: MedusaContracts.API.Store.Orders.Request.GetHeaders
            ) async throws(Medusa.Failure) -> Medusa.StoreOrderResponse
        }
    }
}

extension MedusaContracts.API.Store.Orders: HTTP.Interface {}

extension MedusaContracts.API.Store.Orders.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "store/orders"
        HTTP.Query.form(MedusaContracts.API.Store.Orders.Request.ListQuery.self)
        HTTP.Header.record(MedusaContracts.API.Store.Orders.Request.ListHeaders.self)
    }
}

extension MedusaContracts.API.Store.Orders.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "store/orders"
        \.id
        HTTP.Query.form(MedusaContracts.API.Store.Orders.Request.GetQuery.self)
        HTTP.Header.record(MedusaContracts.API.Store.Orders.Request.GetHeaders.self)
    }
}

extension MedusaContracts.API.Store.Orders {
    public enum Request {}
}

extension MedusaContracts.API.Store.Orders.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?
        public var offset: Double?
        public var limit: Double?
        public var order: String?
        public var id: MedusaContracts.API.Store.Orders.Request.ListQuery.Id?
        @Named("$and")
        public var and: [[String: String]]?
        @Named("$or")
        public var or: [[String: String]]?
        public var status: MedusaContracts.API.Store.Orders.Request.ListQuery.Status?
        public var withDeleted: Bool?
        public var locale: String?

        public init(
            fields: String? = nil,
            offset: Double? = nil,
            limit: Double? = nil,
            order: String? = nil,
            id: MedusaContracts.API.Store.Orders.Request.ListQuery.Id? = nil,
            and: [[String: String]]? = nil,
            or: [[String: String]]? = nil,
            status: MedusaContracts.API.Store.Orders.Request.ListQuery.Status? = nil,
            withDeleted: Bool? = nil,
            locale: String? = nil
        ) {
            self.fields = fields
            self.offset = offset
            self.limit = limit
            self.order = order
            self.id = id
            self.and = and
            self.or = or
            self.status = status
            self.withDeleted = withDeleted
            self.locale = locale
        }
    }
}

extension MedusaContracts.API.Store.Orders.Request {
    public struct ListHeaders: Hashable, HTTP.Header.Record {
        public var xMedusaLocale: String?

        public init(xMedusaLocale: String? = nil) {
            self.xMedusaLocale = xMedusaLocale
        }
    }
}

extension MedusaContracts.API.Store.Orders.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?
        public var locale: String?

        public init(fields: String? = nil, locale: String? = nil) {
            self.fields = fields
            self.locale = locale
        }
    }
}

extension MedusaContracts.API.Store.Orders.Request {
    public struct GetHeaders: Hashable, HTTP.Header.Record {
        public var xMedusaLocale: String?

        public init(xMedusaLocale: String? = nil) {
            self.xMedusaLocale = xMedusaLocale
        }
    }
}

extension MedusaContracts.API.Store.Orders {
    public enum Reply {}
}

extension MedusaContracts.API.Store.Orders.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var limit: Double
        public var offset: Double
        public var count: Double
        public var orders: [Medusa.StoreOrder]

        public init(limit: Double, offset: Double, count: Double, orders: [Medusa.StoreOrder]) {
            self.limit = limit
            self.offset = offset
            self.count = count
            self.orders = orders
        }
    }
}

extension MedusaContracts.API.Store.Orders.Request.ListQuery.Id {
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

extension MedusaContracts.API.Store.Orders.Request.ListQuery.Status.Choice {
    public var description: String { rawValue }
}

extension MedusaContracts.API.Store.Orders.Request.ListQuery.Status.List {
    public var description: String { rawValue }
}

extension MedusaContracts.API.Store.Orders.Request.ListQuery.Status {
    public static var fields: Medusa.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Medusa.read(MedusaContracts.API.Store.Orders.Request.ListQuery.Status.Choice.fields, node) { return .choice(value) }
                if let value = Medusa.read(Form.Repeated(MedusaContracts.API.Store.Orders.Request.ListQuery.Status.List.fields), node) { return .list(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .choice(let value): try MedusaContracts.API.Store.Orders.Request.ListQuery.Status.Choice.fields.serialize(value, into: &node)
                case .list(let value): try Form.Repeated(MedusaContracts.API.Store.Orders.Request.ListQuery.Status.List.fields).serialize(value, into: &node)
                }
            }
        )
    }
}

extension MedusaContracts.API.Store.Orders.Request.ListQuery.Status {
    public enum Choice: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case canceled
        case requiresAction = "requires_action"
        case pending
        case completed
        case draft
        case archived
    }
}

extension MedusaContracts.API.Store.Orders.Request.ListQuery.Status {
    public enum List: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case canceled
        case requiresAction = "requires_action"
        case pending
        case completed
        case draft
        case archived
    }
}

extension MedusaContracts.API.Store.Orders.Request.ListQuery {
    public indirect enum Id: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts.API.Store.Orders.Request.ListQuery {
    public indirect enum Status: Hashable, Sendable, Form.Coded {
        case choice(MedusaContracts.API.Store.Orders.Request.ListQuery.Status.Choice)
        case list([MedusaContracts.API.Store.Orders.Request.ListQuery.Status.List])
    }
}

extension MedusaContracts.API.Store.Orders.Request.ListHeaders {
    public static var names: [String] { ["x-medusa-locale"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xMedusaLocale: values.xMedusaLocale)
    }

    public var values: Values { .init(xMedusaLocale: xMedusaLocale) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MedusaContracts.API.Store.Orders.Request.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-medusa-locale")
        public var xMedusaLocale: String?

        public init(xMedusaLocale: String? = nil) {
            self.xMedusaLocale = xMedusaLocale
        }
    }
}

extension MedusaContracts.API.Store.Orders.Request.GetHeaders {
    public static var names: [String] { ["x-medusa-locale"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xMedusaLocale: values.xMedusaLocale)
    }

    public var values: Values { .init(xMedusaLocale: xMedusaLocale) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MedusaContracts.API.Store.Orders.Request.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-medusa-locale")
        public var xMedusaLocale: String?

        public init(xMedusaLocale: String? = nil) {
            self.xMedusaLocale = xMedusaLocale
        }
    }
}
