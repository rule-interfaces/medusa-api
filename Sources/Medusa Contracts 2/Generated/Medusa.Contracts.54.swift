public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Medusa_Types
public import Medusa_Types_2

extension MedusaContracts2.Admin.OrderEdits {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Items: Items.Interface, Sendable {
        public protocol Interface {
            var item: MedusaContracts2.Admin.OrderEdits.Items.Item { get }
            func create(id: String, _ request: MedusaContracts2.Admin.OrderEdits.Items.Request.Create) async throws(Medusa.Failure) -> Medusa.AdminOrderEditPreviewResponse
            func update(id: String, actionId: String, _ request: MedusaContracts2.Admin.OrderEdits.Items.Request.Update) async throws(Medusa.Failure) -> Medusa.AdminOrderEditPreviewResponse
            func delete(id: String, actionId: String) async throws(Medusa.Failure) -> Medusa.AdminOrderEditPreviewResponse
        }
    }
}

extension MedusaContracts2.Admin.OrderEdits.Items: HTTP.Interface {}

extension MedusaContracts2.Admin.OrderEdits.Items.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/order-edits"
        \.id
        "items"
        HTTP.Body.json(MedusaContracts2.Admin.OrderEdits.Items.Request.Create.self)
    }
}

extension MedusaContracts2.Admin.OrderEdits.Items.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/order-edits"
        \.id
        "items"
        \.actionId
        HTTP.Body.json(MedusaContracts2.Admin.OrderEdits.Items.Request.Update.self)
    }
}

extension MedusaContracts2.Admin.OrderEdits.Items.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "admin/order-edits"
        \.id
        "items"
        \.actionId
    }
}

extension MedusaContracts2.Admin.OrderEdits.Items {
    public enum Request {}
}

extension MedusaContracts2.Admin.OrderEdits.Items.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var items: [MedusaContracts2.Admin.OrderEdits.Items.Request.Create.Items]?

        public init(items: [MedusaContracts2.Admin.OrderEdits.Items.Request.Create.Items]? = nil) {
            self.items = items
        }
    }
}

extension MedusaContracts2.Admin.OrderEdits.Items.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var quantity: Double?
        public var internalNote: String?
        public var unitPrice: Double?
        public var compareAtUnitPrice: Double?

        public init(quantity: Double? = nil, internalNote: String? = nil, unitPrice: Double? = nil, compareAtUnitPrice: Double? = nil) {
            self.quantity = quantity
            self.internalNote = internalNote
            self.unitPrice = unitPrice
            self.compareAtUnitPrice = compareAtUnitPrice
        }
    }
}

extension MedusaContracts2.Admin.OrderEdits.Items.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Items: Hashable, Sendable, JSON.Coded {
        public var variantId: String
        public var quantity: Double
        public var unitPrice: Double?
        public var internalNote: String?
        public var allowBackorder: Bool?
        public var metadata: JSON?
        public var compareAtUnitPrice: Double?

        public init(variantId: String, quantity: Double, unitPrice: Double? = nil, internalNote: String? = nil, allowBackorder: Bool? = nil, metadata: JSON? = nil, compareAtUnitPrice: Double? = nil) {
            self.variantId = variantId
            self.quantity = quantity
            self.unitPrice = unitPrice
            self.internalNote = internalNote
            self.allowBackorder = allowBackorder
            self.metadata = metadata
            self.compareAtUnitPrice = compareAtUnitPrice
        }
    }
}
