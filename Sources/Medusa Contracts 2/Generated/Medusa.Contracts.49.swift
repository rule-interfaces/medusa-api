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
    public struct Locales: Locales.Interface, Sendable {
        public protocol Interface {
            func list(_ query: MedusaContracts2.Admin.Locales.Request.ListQuery) async throws(Medusa.Failure) -> Medusa.AdminLocaleListResponse
            func get(code: String, _ query: MedusaContracts2.Admin.Locales.Request.GetQuery) async throws(Medusa.Failure) -> Medusa.AdminLocaleResponse
        }
    }
}

extension MedusaContracts2.Admin.Locales: HTTP.Interface {}

extension MedusaContracts2.Admin.Locales.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/locales"
        HTTP.Query.form(MedusaContracts2.Admin.Locales.Request.ListQuery.self)
    }
}

extension MedusaContracts2.Admin.Locales.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/locales"
        \.code
        HTTP.Query.form(MedusaContracts2.Admin.Locales.Request.GetQuery.self)
    }
}

extension MedusaContracts2.Admin.Locales {
    public enum Request {}
}

extension MedusaContracts2.Admin.Locales.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var q: String?
        public var code: MedusaContracts2.Admin.Locales.Request.ListQuery.Code?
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
            q: String? = nil,
            code: MedusaContracts2.Admin.Locales.Request.ListQuery.Code? = nil,
            limit: Double? = nil,
            offset: Double? = nil,
            order: String? = nil,
            withDeleted: Bool? = nil,
            fields: String? = nil,
            and: [[String: String]]? = nil,
            or: [[String: String]]? = nil
        ) {
            self.q = q
            self.code = code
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

extension MedusaContracts2.Admin.Locales.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension MedusaContracts2.Admin.Locales.Request.ListQuery.Code {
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

extension MedusaContracts2.Admin.Locales.Request.ListQuery {
    public indirect enum Code: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}
