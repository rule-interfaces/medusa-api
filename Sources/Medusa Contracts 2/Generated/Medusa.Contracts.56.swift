public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Medusa_Types
public import Medusa_Types_2

extension MedusaContracts2.Admin {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct OrderEdits: OrderEdits.Interface, Sendable {
        public protocol Interface {
            var items: MedusaContracts2.Admin.OrderEdits.Items { get }
            var shippingMethod: MedusaContracts2.Admin.OrderEdits.ShippingMethod { get }
            func create(_ request: MedusaContracts2.Admin.OrderEdits.RequestValues.Create) async throws(Medusa.Failure) -> Medusa.AdminOrderEditResponse
            func delete(id: String) async throws(Medusa.Failure) -> MedusaContracts2.Admin.OrderEdits.Reply.Delete
            func confirm(id: String) async throws(Medusa.Failure) -> Medusa.AdminOrderEditPreviewResponse
            func request(id: String, _ request: MedusaContracts2.Admin.OrderEdits.RequestValues.Request) async throws(Medusa.Failure) -> Medusa.AdminOrderEditPreviewResponse
        }
    }
}

extension MedusaContracts2.Admin.OrderEdits: HTTP.Interface {}

extension MedusaContracts2.Admin.OrderEdits.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/order-edits"
        HTTP.Body.json(MedusaContracts2.Admin.OrderEdits.RequestValues.Create.self)
    }
}

extension MedusaContracts2.Admin.OrderEdits.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "admin/order-edits"
        \.id
    }
}

extension MedusaContracts2.Admin.OrderEdits.Confirm: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/order-edits"
        \.id
        "confirm"
    }
}

extension MedusaContracts2.Admin.OrderEdits.Request: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/order-edits"
        \.id
        "request"
        HTTP.Body.json(MedusaContracts2.Admin.OrderEdits.RequestValues.Request.self)
    }
}

extension MedusaContracts2.Admin.OrderEdits {
    public enum RequestValues {}
}

extension MedusaContracts2.Admin.OrderEdits.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var orderId: String
        public var description: String?
        public var internalNote: String?
        public var metadata: JSON?

        public init(orderId: String, description: String? = nil, internalNote: String? = nil, metadata: JSON? = nil) {
            self.orderId = orderId
            self.description = description
            self.internalNote = internalNote
            self.metadata = metadata
        }
    }
}

extension MedusaContracts2.Admin.OrderEdits.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Request: Hashable, Sendable, JSON.Coded {
        public var noNotification: Bool?

        public init(noNotification: Bool? = nil) {
            self.noNotification = noNotification
        }
    }
}

extension MedusaContracts2.Admin.OrderEdits {
    public enum Reply {}
}

extension MedusaContracts2.Admin.OrderEdits.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var object: String
        public var deleted: Bool

        public init(id: String, object: String, deleted: Bool) {
            self.id = id
            self.object = object
            self.deleted = deleted
        }
    }
}
