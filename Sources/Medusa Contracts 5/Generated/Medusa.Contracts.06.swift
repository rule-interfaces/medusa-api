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

extension MedusaContracts5.Admin {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TaxProviders: TaxProviders.Interface, Sendable {
        public protocol Interface {
            func list(_ query: MedusaContracts5.Admin.TaxProviders.Request.ListQuery) async throws(Medusa.Failure) -> MedusaContracts5.Admin.TaxProviders.Reply.List
        }
    }
}

extension MedusaContracts5.Admin.TaxProviders: HTTP.Interface {}

extension MedusaContracts5.Admin.TaxProviders.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/tax-providers"
        HTTP.Query.form(MedusaContracts5.Admin.TaxProviders.Request.ListQuery.self)
    }
}

extension MedusaContracts5.Admin.TaxProviders {
    public enum Request {}
}

extension MedusaContracts5.Admin.TaxProviders.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?
        public var offset: Double?
        public var limit: Double?
        public var order: String?
        public var id: MedusaContracts5.Admin.TaxProviders.Request.ListQuery.Id?
        public var isEnabled: Bool?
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
            id: MedusaContracts5.Admin.TaxProviders.Request.ListQuery.Id? = nil,
            isEnabled: Bool? = nil,
            and: [[String: String]]? = nil,
            or: [[String: String]]? = nil,
            withDeleted: Bool? = nil
        ) {
            self.fields = fields
            self.offset = offset
            self.limit = limit
            self.order = order
            self.id = id
            self.isEnabled = isEnabled
            self.and = and
            self.or = or
            self.withDeleted = withDeleted
        }
    }
}

extension MedusaContracts5.Admin.TaxProviders {
    public enum Reply {}
}

extension MedusaContracts5.Admin.TaxProviders.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var limit: Double
        public var offset: Double
        public var count: Double
        public var taxProviders: [Medusa.AdminTaxProvider]
        public var estimateCount: Double?

        public init(limit: Double, offset: Double, count: Double, taxProviders: [Medusa.AdminTaxProvider], estimateCount: Double? = nil) {
            self.limit = limit
            self.offset = offset
            self.count = count
            self.taxProviders = taxProviders
            self.estimateCount = estimateCount
        }
    }
}

extension MedusaContracts5.Admin.TaxProviders.Request.ListQuery.Id {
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

extension MedusaContracts5.Admin.TaxProviders.Request.ListQuery {
    public indirect enum Id: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}
