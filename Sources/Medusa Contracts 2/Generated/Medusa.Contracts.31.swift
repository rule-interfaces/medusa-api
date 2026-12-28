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
    public struct FulfillmentProviders: FulfillmentProviders.Interface, Sendable {
        public protocol Interface {
            var options: MedusaContracts2.Admin.FulfillmentProviders.Options { get }
            func list(_ query: MedusaContracts2.Admin.FulfillmentProviders.Request.ListQuery) async throws(Medusa.Failure) -> Medusa.AdminFulfillmentProviderListResponse
        }
    }
}

extension MedusaContracts2.Admin.FulfillmentProviders: HTTP.Interface {}

extension MedusaContracts2.Admin.FulfillmentProviders.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/fulfillment-providers"
        HTTP.Query.form(MedusaContracts2.Admin.FulfillmentProviders.Request.ListQuery.self)
    }
}

extension MedusaContracts2.Admin.FulfillmentProviders {
    public enum Request {}
}

extension MedusaContracts2.Admin.FulfillmentProviders.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?
        public var offset: Double?
        public var limit: Double?
        public var order: String?
        public var id: MedusaContracts2.Admin.FulfillmentProviders.Request.ListQuery.Id?
        public var isEnabled: Bool?
        public var q: String?
        public var stockLocationId: MedusaContracts2.Admin.FulfillmentProviders.Request.ListQuery.StockLocationId?
        public var withDeleted: Bool?

        public init(
            fields: String? = nil,
            offset: Double? = nil,
            limit: Double? = nil,
            order: String? = nil,
            id: MedusaContracts2.Admin.FulfillmentProviders.Request.ListQuery.Id? = nil,
            isEnabled: Bool? = nil,
            q: String? = nil,
            stockLocationId: MedusaContracts2.Admin.FulfillmentProviders.Request.ListQuery.StockLocationId? = nil,
            withDeleted: Bool? = nil
        ) {
            self.fields = fields
            self.offset = offset
            self.limit = limit
            self.order = order
            self.id = id
            self.isEnabled = isEnabled
            self.q = q
            self.stockLocationId = stockLocationId
            self.withDeleted = withDeleted
        }
    }
}

extension MedusaContracts2.Admin.FulfillmentProviders.Request.ListQuery.Id {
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

extension MedusaContracts2.Admin.FulfillmentProviders.Request.ListQuery.StockLocationId {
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

extension MedusaContracts2.Admin.FulfillmentProviders.Request.ListQuery {
    public indirect enum Id: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts2.Admin.FulfillmentProviders.Request.ListQuery {
    public indirect enum StockLocationId: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}
