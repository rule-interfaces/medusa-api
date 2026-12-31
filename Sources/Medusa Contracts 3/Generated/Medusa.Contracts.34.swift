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

extension MedusaContracts3.Admin.Products {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Options: Options.Interface, Sendable {
        public protocol Interface {
            var batch: MedusaContracts3.Admin.Products.Options.Batch { get }
            func list(id: String, _ query: MedusaContracts3.Admin.Products.Options.Request.ListQuery) async throws(Medusa.Failure) -> MedusaContracts3.Admin.Products.Options.Reply.List
        }
    }
}

extension MedusaContracts3.Admin.Products.Options: HTTP.Interface {}

extension MedusaContracts3.Admin.Products.Options.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/products"
        \.id
        "options"
        HTTP.Query.form(MedusaContracts3.Admin.Products.Options.Request.ListQuery.self)
    }
}

extension MedusaContracts3.Admin.Products.Options {
    public enum Request {}
}

extension MedusaContracts3.Admin.Products.Options.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?
        public var offset: Double?
        public var limit: Double?
        public var order: String?
        public var q: String?
        public var id: MedusaContracts3.Admin.Products.Options.Request.ListQuery.Id?
        public var title: MedusaContracts3.Admin.Products.Options.Request.ListQuery.Title?
        @Named("$and")
        public var and: [[String: String]]?
        @Named("$or")
        public var or: [[String: String]]?
        public var withDeleted: Bool?
        public var isExclusive: Bool?

        public init(
            fields: String? = nil,
            offset: Double? = nil,
            limit: Double? = nil,
            order: String? = nil,
            q: String? = nil,
            id: MedusaContracts3.Admin.Products.Options.Request.ListQuery.Id? = nil,
            title: MedusaContracts3.Admin.Products.Options.Request.ListQuery.Title? = nil,
            and: [[String: String]]? = nil,
            or: [[String: String]]? = nil,
            withDeleted: Bool? = nil,
            isExclusive: Bool? = nil
        ) {
            self.fields = fields
            self.offset = offset
            self.limit = limit
            self.order = order
            self.q = q
            self.id = id
            self.title = title
            self.and = and
            self.or = or
            self.withDeleted = withDeleted
            self.isExclusive = isExclusive
        }
    }
}

extension MedusaContracts3.Admin.Products.Options {
    public enum Reply {}
}

extension MedusaContracts3.Admin.Products.Options.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var limit: Double
        public var offset: Double
        public var count: Double
        public var productOptions: [Medusa.AdminProductOption]

        public init(limit: Double, offset: Double, count: Double, productOptions: [Medusa.AdminProductOption]) {
            self.limit = limit
            self.offset = offset
            self.count = count
            self.productOptions = productOptions
        }
    }
}

extension MedusaContracts3.Admin.Products.Options.Request.ListQuery.Id {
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

extension MedusaContracts3.Admin.Products.Options.Request.ListQuery.Title {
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

extension MedusaContracts3.Admin.Products.Options.Request.ListQuery {
    public indirect enum Id: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts3.Admin.Products.Options.Request.ListQuery {
    public indirect enum Title: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}
