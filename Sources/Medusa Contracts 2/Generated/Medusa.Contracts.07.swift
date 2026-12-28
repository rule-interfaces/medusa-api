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
    public struct ShippingMethods: ShippingMethods.Interface, Sendable {
        public protocol Interface {
            var method: MedusaContracts2.Admin.DraftOrders.Edit.ShippingMethods.Method { get }
            func create(id: String, _ request: MedusaContracts2.Admin.DraftOrders.Edit.ShippingMethods.Request.Create) async throws(Medusa.Failure)
            func update(id: String, actionId: String, _ request: MedusaContracts2.Admin.DraftOrders.Edit.ShippingMethods.Request.Update) async throws(Medusa.Failure)
            func delete(id: String, actionId: String) async throws(Medusa.Failure)
        }
    }
}

extension MedusaContracts2.Admin.DraftOrders.Edit.ShippingMethods: HTTP.Interface {}

extension MedusaContracts2.Admin.DraftOrders.Edit.ShippingMethods.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/draft-orders"
        \.id
        "edit/shipping-methods"
        HTTP.Body.json(MedusaContracts2.Admin.DraftOrders.Edit.ShippingMethods.Request.Create.self)
    }
}

extension MedusaContracts2.Admin.DraftOrders.Edit.ShippingMethods.Update: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/draft-orders"
        \.id
        "edit/shipping-methods"
        \.actionId
        HTTP.Body.json(MedusaContracts2.Admin.DraftOrders.Edit.ShippingMethods.Request.Update.self)
    }
}

extension MedusaContracts2.Admin.DraftOrders.Edit.ShippingMethods.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "admin/draft-orders"
        \.id
        "edit/shipping-methods"
        \.actionId
    }
}

extension MedusaContracts2.Admin.DraftOrders.Edit.ShippingMethods {
    public enum Request {}
}

extension MedusaContracts2.Admin.DraftOrders.Edit.ShippingMethods.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var shippingOptionId: String
        public var customAmount: Double?
        public var description: String?
        public var internalNote: String?
        public var metadata: JSON?

        public init(shippingOptionId: String, customAmount: Double? = nil, description: String? = nil, internalNote: String? = nil, metadata: JSON? = nil) {
            self.shippingOptionId = shippingOptionId
            self.customAmount = customAmount
            self.description = description
            self.internalNote = internalNote
            self.metadata = metadata
        }
    }
}

extension MedusaContracts2.Admin.DraftOrders.Edit.ShippingMethods.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var shippingOptionId: String
        public var customAmount: Double?
        public var description: String?
        public var internalNote: String?
        public var metadata: JSON?

        public init(shippingOptionId: String, customAmount: Double? = nil, description: String? = nil, internalNote: String? = nil, metadata: JSON? = nil) {
            self.shippingOptionId = shippingOptionId
            self.customAmount = customAmount
            self.description = description
            self.internalNote = internalNote
            self.metadata = metadata
        }
    }
}
