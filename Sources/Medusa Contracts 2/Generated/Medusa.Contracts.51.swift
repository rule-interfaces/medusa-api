import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Medusa_Types
public import Medusa_Types_1

extension MedusaContracts2.Admin {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Notifications: Notifications.Interface, Sendable {
        public protocol Interface {
            func list(_ query: MedusaContracts2.Admin.Notifications.Request.ListQuery) async throws(Medusa.Failure) -> Medusa.AdminNotificationListResponse
            func get(id: String, _ query: MedusaContracts2.Admin.Notifications.Request.GetQuery) async throws(Medusa.Failure) -> Medusa.AdminNotificationResponse
        }
    }
}

extension MedusaContracts2.Admin.Notifications: HTTP.Interface {}

extension MedusaContracts2.Admin.Notifications.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/notifications"
        HTTP.Query.form(MedusaContracts2.Admin.Notifications.Request.ListQuery.self)
    }
}

extension MedusaContracts2.Admin.Notifications.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/notifications"
        \.id
        HTTP.Query.form(MedusaContracts2.Admin.Notifications.Request.GetQuery.self)
    }
}

extension MedusaContracts2.Admin.Notifications {
    public enum Request {}
}

extension MedusaContracts2.Admin.Notifications.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?
        public var offset: Double?
        public var limit: Double?
        public var order: String?
        public var q: String?
        public var id: MedusaContracts2.Admin.Notifications.Request.ListQuery.Id?
        public var channel: MedusaContracts2.Admin.Notifications.Request.ListQuery.Channel?
        @Named("$and")
        public var and: [[String: String]]?
        @Named("$or")
        public var or: [[String: String]]?
        public var withDeleted: Bool?
        public var to: MedusaContracts2.Admin.Notifications.Request.ListQuery.To?

        public init(
            fields: String? = nil,
            offset: Double? = nil,
            limit: Double? = nil,
            order: String? = nil,
            q: String? = nil,
            id: MedusaContracts2.Admin.Notifications.Request.ListQuery.Id? = nil,
            channel: MedusaContracts2.Admin.Notifications.Request.ListQuery.Channel? = nil,
            and: [[String: String]]? = nil,
            or: [[String: String]]? = nil,
            withDeleted: Bool? = nil,
            to: MedusaContracts2.Admin.Notifications.Request.ListQuery.To? = nil
        ) {
            self.fields = fields
            self.offset = offset
            self.limit = limit
            self.order = order
            self.q = q
            self.id = id
            self.channel = channel
            self.and = and
            self.or = or
            self.withDeleted = withDeleted
            self.to = to
        }
    }
}

extension MedusaContracts2.Admin.Notifications.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension MedusaContracts2.Admin.Notifications.Request.ListQuery.Id {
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

extension MedusaContracts2.Admin.Notifications.Request.ListQuery.Channel {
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

extension MedusaContracts2.Admin.Notifications.Request.ListQuery.To {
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

extension MedusaContracts2.Admin.Notifications.Request.ListQuery {
    public indirect enum Id: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts2.Admin.Notifications.Request.ListQuery {
    public indirect enum Channel: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts2.Admin.Notifications.Request.ListQuery {
    public indirect enum To: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}
