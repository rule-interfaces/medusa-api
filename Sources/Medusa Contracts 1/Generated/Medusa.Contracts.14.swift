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

extension MedusaContracts1.Admin {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Currencies: Currencies.Interface, Sendable {
        public protocol Interface {
            func list(_ query: MedusaContracts1.Admin.Currencies.Request.ListQuery) async throws(Medusa.Failure) -> Medusa.AdminCurrencyListResponse
            func get(code: String, _ query: MedusaContracts1.Admin.Currencies.Request.GetQuery) async throws(Medusa.Failure) -> Medusa.AdminCurrencyResponse
        }
    }
}

extension MedusaContracts1.Admin.Currencies: HTTP.Interface {}

extension MedusaContracts1.Admin.Currencies.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/currencies"
        HTTP.Query.form(MedusaContracts1.Admin.Currencies.Request.ListQuery.self)
    }
}

extension MedusaContracts1.Admin.Currencies.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/currencies"
        \.code
        HTTP.Query.form(MedusaContracts1.Admin.Currencies.Request.GetQuery.self)
    }
}

extension MedusaContracts1.Admin.Currencies {
    public enum Request {}
}

extension MedusaContracts1.Admin.Currencies.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?
        public var offset: Double?
        public var limit: Double?
        public var order: String?
        public var q: String?
        public var code: MedusaContracts1.Admin.Currencies.Request.ListQuery.Code?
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
            code: MedusaContracts1.Admin.Currencies.Request.ListQuery.Code? = nil,
            and: [[String: String]]? = nil,
            or: [[String: String]]? = nil,
            withDeleted: Bool? = nil
        ) {
            self.fields = fields
            self.offset = offset
            self.limit = limit
            self.order = order
            self.q = q
            self.code = code
            self.and = and
            self.or = or
            self.withDeleted = withDeleted
        }
    }
}

extension MedusaContracts1.Admin.Currencies.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension MedusaContracts1.Admin.Currencies.Request.ListQuery.Code {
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

extension MedusaContracts1.Admin.Currencies.Request.ListQuery {
    public indirect enum Code: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}
