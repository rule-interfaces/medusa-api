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

extension MedusaContracts5.Admin {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Stores: Stores.Interface, Sendable {
        public protocol Interface {
            func list(_ query: MedusaContracts5.Admin.Stores.Request.ListQuery) async throws(Medusa.Failure) -> Medusa.AdminStoreListResponse
            func get(id: String, _ query: MedusaContracts5.Admin.Stores.Request.GetQuery) async throws(Medusa.Failure) -> Medusa.AdminStoreResponse
            func update(
                id: String,
                _ query: MedusaContracts5.Admin.Stores.Request.UpdateQuery,
                _ request: MedusaContracts5.Admin.Stores.Request.Update
            ) async throws(Medusa.Failure) -> Medusa.AdminStoreResponse
        }
    }
}

extension MedusaContracts5.Admin.Stores: HTTP.Interface {}

extension MedusaContracts5.Admin.Stores.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/stores"
        HTTP.Query.form(MedusaContracts5.Admin.Stores.Request.ListQuery.self)
    }
}

extension MedusaContracts5.Admin.Stores.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/stores"
        \.id
        HTTP.Query.form(MedusaContracts5.Admin.Stores.Request.GetQuery.self)
    }
}

extension MedusaContracts5.Admin.Stores.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/stores"
        \.id
        HTTP.Query.form(MedusaContracts5.Admin.Stores.Request.UpdateQuery.self)
        HTTP.Body.json(MedusaContracts5.Admin.Stores.Request.Update.self)
    }
}

extension MedusaContracts5.Admin.Stores {
    public enum Request {}
}

extension MedusaContracts5.Admin.Stores.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?
        public var offset: Double?
        public var limit: Double?
        public var order: String?
        public var q: String?
        public var id: MedusaContracts5.Admin.Stores.Request.ListQuery.Id?
        public var name: MedusaContracts5.Admin.Stores.Request.ListQuery.Name?
        @Named("$and")
        public var and: [[String: String]]?
        @Named("$or")
        public var or: [[String: String]]?
        public var withDeleted: Bool?

        public init(
            fields: String? = nil,
            offset: Double? = nil,
            limit: Double? = nil,
            order: String? = nil,
            q: String? = nil,
            id: MedusaContracts5.Admin.Stores.Request.ListQuery.Id? = nil,
            name: MedusaContracts5.Admin.Stores.Request.ListQuery.Name? = nil,
            and: [[String: String]]? = nil,
            or: [[String: String]]? = nil,
            withDeleted: Bool? = nil
        ) {
            self.fields = fields
            self.offset = offset
            self.limit = limit
            self.order = order
            self.q = q
            self.id = id
            self.name = name
            self.and = and
            self.or = or
            self.withDeleted = withDeleted
        }
    }
}

extension MedusaContracts5.Admin.Stores.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension MedusaContracts5.Admin.Stores.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension MedusaContracts5.Admin.Stores.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var supportedCurrencies: [Medusa.AdminUpdateStoreSupportedCurrency]?
        public var defaultSalesChannelId: String?
        public var defaultRegionId: String?
        public var defaultLocationId: String?
        public var metadata: JSON?
        public var supportedLocales: [Medusa.AdminUpdateStoreSupportedLocale]?

        public init(
            name: String? = nil,
            supportedCurrencies: [Medusa.AdminUpdateStoreSupportedCurrency]? = nil,
            defaultSalesChannelId: String? = nil,
            defaultRegionId: String? = nil,
            defaultLocationId: String? = nil,
            metadata: JSON? = nil,
            supportedLocales: [Medusa.AdminUpdateStoreSupportedLocale]? = nil
        ) {
            self.name = name
            self.supportedCurrencies = supportedCurrencies
            self.defaultSalesChannelId = defaultSalesChannelId
            self.defaultRegionId = defaultRegionId
            self.defaultLocationId = defaultLocationId
            self.metadata = metadata
            self.supportedLocales = supportedLocales
        }
    }
}

extension MedusaContracts5.Admin.Stores.Request.ListQuery.Id {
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

extension MedusaContracts5.Admin.Stores.Request.ListQuery.Name {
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

extension MedusaContracts5.Admin.Stores.Request.ListQuery {
    public indirect enum Id: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts5.Admin.Stores.Request.ListQuery {
    public indirect enum Name: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}
