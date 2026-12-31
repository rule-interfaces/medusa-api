public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Medusa_Types
public import Medusa_Types_2

extension MedusaContracts2.Admin.OrderEdits.Items {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Item: Item.Interface, Sendable {
        public protocol Interface {
            func update(id: String, itemId: String, _ request: MedusaContracts2.Admin.OrderEdits.Items.Item.Request.Update) async throws(Medusa.Failure) -> Medusa.AdminOrderEditPreviewResponse
        }
    }
}

extension MedusaContracts2.Admin.OrderEdits.Items.Item: HTTP.Interface {}

extension MedusaContracts2.Admin.OrderEdits.Items.Item.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/order-edits"
        \.id
        "items/item"
        \.itemId
        HTTP.Body.json(MedusaContracts2.Admin.OrderEdits.Items.Item.Request.Update.self)
    }
}

extension MedusaContracts2.Admin.OrderEdits.Items.Item {
    public enum Request {}
}

extension MedusaContracts2.Admin.OrderEdits.Items.Item.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var quantity: Double
        public var internalNote: String?
        public var unitPrice: Double?
        public var compareAtUnitPrice: Double?
        public var metadata: JSON?

        public init(quantity: Double, internalNote: String? = nil, unitPrice: Double? = nil, compareAtUnitPrice: Double? = nil, metadata: JSON? = nil) {
            self.quantity = quantity
            self.internalNote = internalNote
            self.unitPrice = unitPrice
            self.compareAtUnitPrice = compareAtUnitPrice
            self.metadata = metadata
        }
    }
}
