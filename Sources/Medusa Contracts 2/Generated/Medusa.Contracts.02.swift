public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Medusa_Types

extension MedusaContracts2.Admin.DraftOrders.Edit.Items {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Item: Item.Interface, Sendable {
        public protocol Interface {
            func update(id: String, itemId: String, _ request: MedusaContracts2.Admin.DraftOrders.Edit.Items.Item.Request.Update) async throws(Medusa.Failure)
        }
    }
}

extension MedusaContracts2.Admin.DraftOrders.Edit.Items.Item: HTTP.Interface {}

extension MedusaContracts2.Admin.DraftOrders.Edit.Items.Item.Update: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/draft-orders"
        \.id
        "edit/items/item"
        \.itemId
        HTTP.Body.json(MedusaContracts2.Admin.DraftOrders.Edit.Items.Item.Request.Update.self)
    }
}

extension MedusaContracts2.Admin.DraftOrders.Edit.Items.Item {
    public enum Request {}
}

extension MedusaContracts2.Admin.DraftOrders.Edit.Items.Item.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var quantity: Double
        public var unitPrice: Double?
        public var compareAtUnitPrice: Double?
        public var internalNote: String?
        public var metadata: JSON?

        public init(quantity: Double, unitPrice: Double? = nil, compareAtUnitPrice: Double? = nil, internalNote: String? = nil, metadata: JSON? = nil) {
            self.quantity = quantity
            self.unitPrice = unitPrice
            self.compareAtUnitPrice = compareAtUnitPrice
            self.internalNote = internalNote
            self.metadata = metadata
        }
    }
}
