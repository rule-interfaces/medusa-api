public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Medusa_Types

extension MedusaContracts2.Admin.DraftOrders.Edit.ShippingMethods {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Method: Method.Interface, Sendable {
        public protocol Interface {
            func update(id: String, methodId: String, _ request: MedusaContracts2.Admin.DraftOrders.Edit.ShippingMethods.Method.Request.Update) async throws(Medusa.Failure)
            func delete(id: String, methodId: String) async throws(Medusa.Failure)
        }
    }
}

extension MedusaContracts2.Admin.DraftOrders.Edit.ShippingMethods.Method: HTTP.Interface {}

extension MedusaContracts2.Admin.DraftOrders.Edit.ShippingMethods.Method.Update: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/draft-orders"
        \.id
        "edit/shipping-methods/method"
        \.methodId
        HTTP.Body.json(MedusaContracts2.Admin.DraftOrders.Edit.ShippingMethods.Method.Request.Update.self)
    }
}

extension MedusaContracts2.Admin.DraftOrders.Edit.ShippingMethods.Method.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "admin/draft-orders"
        \.id
        "edit/shipping-methods/method"
        \.methodId
    }
}

extension MedusaContracts2.Admin.DraftOrders.Edit.ShippingMethods.Method {
    public enum Request {}
}

extension MedusaContracts2.Admin.DraftOrders.Edit.ShippingMethods.Method.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var shippingOptionId: String?
        public var customAmount: Double?
        public var internalNote: String?

        public init(shippingOptionId: String? = nil, customAmount: Double? = nil, internalNote: String? = nil) {
            self.shippingOptionId = shippingOptionId
            self.customAmount = customAmount
            self.internalNote = internalNote
        }
    }
}
