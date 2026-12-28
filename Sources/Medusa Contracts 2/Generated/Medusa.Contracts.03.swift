public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Medusa_Types

extension MedusaContracts2.Admin.DraftOrders.Edit {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Items: Items.Interface, Sendable {
        public protocol Interface {
            var item: MedusaContracts2.Admin.DraftOrders.Edit.Items.Item { get }
            func create(id: String, _ request: MedusaContracts2.Admin.DraftOrders.Edit.Items.Request.Create) async throws(Medusa.Failure)
            func update(id: String, actionId: String, _ request: MedusaContracts2.Admin.DraftOrders.Edit.Items.Request.Update) async throws(Medusa.Failure)
            func delete(id: String, actionId: String) async throws(Medusa.Failure)
        }
    }
}

extension MedusaContracts2.Admin.DraftOrders.Edit.Items: HTTP.Interface {}

extension MedusaContracts2.Admin.DraftOrders.Edit.Items.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/draft-orders"
        \.id
        "edit/items"
        HTTP.Body.json(MedusaContracts2.Admin.DraftOrders.Edit.Items.Request.Create.self)
    }
}

extension MedusaContracts2.Admin.DraftOrders.Edit.Items.Update: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/draft-orders"
        \.id
        "edit/items"
        \.actionId
        HTTP.Body.json(MedusaContracts2.Admin.DraftOrders.Edit.Items.Request.Update.self)
    }
}

extension MedusaContracts2.Admin.DraftOrders.Edit.Items.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "admin/draft-orders"
        \.id
        "edit/items"
        \.actionId
    }
}

extension MedusaContracts2.Admin.DraftOrders.Edit.Items {
    public enum Request {}
}

extension MedusaContracts2.Admin.DraftOrders.Edit.Items.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var items: [MedusaContracts2.Admin.DraftOrders.Edit.Items.Request.Create.Items]?

        public init(items: [MedusaContracts2.Admin.DraftOrders.Edit.Items.Request.Create.Items]? = nil) {
            self.items = items
        }
    }
}

extension MedusaContracts2.Admin.DraftOrders.Edit.Items.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var quantity: Double
        public var unitPrice: Double?
        public var compareAtUnitPrice: Double?
        public var internalNote: String?

        public init(quantity: Double, unitPrice: Double? = nil, compareAtUnitPrice: Double? = nil, internalNote: String? = nil) {
            self.quantity = quantity
            self.unitPrice = unitPrice
            self.compareAtUnitPrice = compareAtUnitPrice
            self.internalNote = internalNote
        }
    }
}

extension MedusaContracts2.Admin.DraftOrders.Edit.Items.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Items: Hashable, Sendable, JSON.Coded {
        public var quantity: Double
        public var variantId: String?
        public var title: String?
        public var unitPrice: Double?
        public var compareAtUnitPrice: Double?
        public var internalNote: String?
        public var allowBackorder: Bool?
        public var metadata: JSON?

        public init(
            quantity: Double,
            variantId: String? = nil,
            title: String? = nil,
            unitPrice: Double? = nil,
            compareAtUnitPrice: Double? = nil,
            internalNote: String? = nil,
            allowBackorder: Bool? = nil,
            metadata: JSON? = nil
        ) {
            self.quantity = quantity
            self.variantId = variantId
            self.title = title
            self.unitPrice = unitPrice
            self.compareAtUnitPrice = compareAtUnitPrice
            self.internalNote = internalNote
            self.allowBackorder = allowBackorder
            self.metadata = metadata
        }
    }
}
