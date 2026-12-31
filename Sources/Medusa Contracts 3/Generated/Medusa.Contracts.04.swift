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
public import Medusa_Types_2

extension MedusaContracts3.Admin.Orders {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct LineItems: LineItems.Interface, Sendable {
        public protocol Interface {
            func get(id: String, _ query: MedusaContracts3.Admin.Orders.LineItems.Request.GetQuery) async throws(Medusa.Failure) -> MedusaContracts3.Admin.Orders.LineItems.Reply.Get
        }
    }
}

extension MedusaContracts3.Admin.Orders.LineItems: HTTP.Interface {}

extension MedusaContracts3.Admin.Orders.LineItems.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/orders"
        \.id
        "line-items"
        HTTP.Query.form(MedusaContracts3.Admin.Orders.LineItems.Request.GetQuery.self)
    }
}

extension MedusaContracts3.Admin.Orders.LineItems {
    public enum Request {}
}

extension MedusaContracts3.Admin.Orders.LineItems.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?
        public var id: MedusaContracts3.Admin.Orders.LineItems.Request.GetQuery.Id?
        public var itemId: MedusaContracts3.Admin.Orders.LineItems.Request.GetQuery.ItemId?
        public var version: MedusaContracts3.Admin.Orders.LineItems.Request.GetQuery.Version?

        public init(
            fields: String? = nil,
            id: MedusaContracts3.Admin.Orders.LineItems.Request.GetQuery.Id? = nil,
            itemId: MedusaContracts3.Admin.Orders.LineItems.Request.GetQuery.ItemId? = nil,
            version: MedusaContracts3.Admin.Orders.LineItems.Request.GetQuery.Version? = nil
        ) {
            self.fields = fields
            self.id = id
            self.itemId = itemId
            self.version = version
        }
    }
}

extension MedusaContracts3.Admin.Orders.LineItems {
    public enum Reply {}
}

extension MedusaContracts3.Admin.Orders.LineItems.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var orderItems: [Medusa.AdminOrderItem]

        public init(orderItems: [Medusa.AdminOrderItem]) {
            self.orderItems = orderItems
        }
    }
}

extension MedusaContracts3.Admin.Orders.LineItems.Request.GetQuery.Id {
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

extension MedusaContracts3.Admin.Orders.LineItems.Request.GetQuery.ItemId {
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

extension MedusaContracts3.Admin.Orders.LineItems.Request.GetQuery.Version {
    public static var fields: Medusa.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Medusa.read(Double.fields, node) { return .number(value) }
                if let value = Medusa.read(Form.Repeated(Double.fields), node) { return .list(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .number(let value): try Double.fields.serialize(value, into: &node)
                case .list(let value): try Form.Repeated(Double.fields).serialize(value, into: &node)
                }
            }
        )
    }
}

extension MedusaContracts3.Admin.Orders.LineItems.Request.GetQuery {
    public indirect enum Id: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts3.Admin.Orders.LineItems.Request.GetQuery {
    public indirect enum ItemId: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts3.Admin.Orders.LineItems.Request.GetQuery {
    public indirect enum Version: Hashable, Sendable, Form.Coded {
        case number(Double)
        case list([Double])
    }
}
