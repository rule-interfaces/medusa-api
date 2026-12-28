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

extension MedusaContracts2.Admin.Layouts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Configurations: Configurations.Interface, Sendable {
        public protocol Interface {
            func list(_ query: MedusaContracts2.Admin.Layouts.Configurations.Request.ListQuery) async throws(Medusa.Failure) -> MedusaContracts2.Admin.Layouts.Configurations.Reply.List
        }
    }
}

extension MedusaContracts2.Admin.Layouts.Configurations: HTTP.Interface {}

extension MedusaContracts2.Admin.Layouts.Configurations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/layouts/configurations"
        HTTP.Query.form(MedusaContracts2.Admin.Layouts.Configurations.Request.ListQuery.self)
    }
}

extension MedusaContracts2.Admin.Layouts.Configurations {
    public enum Request {}
}

extension MedusaContracts2.Admin.Layouts.Configurations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var id: MedusaContracts2.Admin.Layouts.Configurations.Request.ListQuery.Id?
        public var zone: MedusaContracts2.Admin.Layouts.Configurations.Request.ListQuery.Zone?
        public var userId: MedusaContracts2.Admin.Layouts.Configurations.Request.ListQuery.UserId?
        public var isSystemDefault: Bool?
        public var limit: Double?
        public var offset: Double?
        public var order: String?
        public var withDeleted: Bool?
        public var fields: String?
        @Named("$and")
        public var and: [[String: String]]?
        @Named("$or")
        public var or: [[String: String]]?

        public init(
            id: MedusaContracts2.Admin.Layouts.Configurations.Request.ListQuery.Id? = nil,
            zone: MedusaContracts2.Admin.Layouts.Configurations.Request.ListQuery.Zone? = nil,
            userId: MedusaContracts2.Admin.Layouts.Configurations.Request.ListQuery.UserId? = nil,
            isSystemDefault: Bool? = nil,
            limit: Double? = nil,
            offset: Double? = nil,
            order: String? = nil,
            withDeleted: Bool? = nil,
            fields: String? = nil,
            and: [[String: String]]? = nil,
            or: [[String: String]]? = nil
        ) {
            self.id = id
            self.zone = zone
            self.userId = userId
            self.isSystemDefault = isSystemDefault
            self.limit = limit
            self.offset = offset
            self.order = order
            self.withDeleted = withDeleted
            self.fields = fields
            self.and = and
            self.or = or
        }
    }
}

extension MedusaContracts2.Admin.Layouts.Configurations {
    public enum Reply {}
}

extension MedusaContracts2.Admin.Layouts.Configurations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var limit: Double
        public var offset: Double
        public var count: Double
        public var layoutConfigurations: [Medusa.AdminLayoutConfiguration]
        public var estimateCount: Double?

        public init(limit: Double, offset: Double, count: Double, layoutConfigurations: [Medusa.AdminLayoutConfiguration], estimateCount: Double? = nil) {
            self.limit = limit
            self.offset = offset
            self.count = count
            self.layoutConfigurations = layoutConfigurations
            self.estimateCount = estimateCount
        }
    }
}

extension MedusaContracts2.Admin.Layouts.Configurations.Request.ListQuery.Id {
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

extension MedusaContracts2.Admin.Layouts.Configurations.Request.ListQuery.Zone {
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

extension MedusaContracts2.Admin.Layouts.Configurations.Request.ListQuery.UserId {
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

extension MedusaContracts2.Admin.Layouts.Configurations.Request.ListQuery {
    public indirect enum Id: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts2.Admin.Layouts.Configurations.Request.ListQuery {
    public indirect enum Zone: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts2.Admin.Layouts.Configurations.Request.ListQuery {
    public indirect enum UserId: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}
