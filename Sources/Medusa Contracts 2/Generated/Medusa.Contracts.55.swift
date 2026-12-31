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
    public struct ShippingMethod: ShippingMethod.Interface, Sendable {
        public protocol Interface {
            func create(id: String, _ request: MedusaContracts2.Admin.OrderEdits.ShippingMethod.Request.Create) async throws(Medusa.Failure) -> Medusa.AdminOrderEditPreviewResponse
            func update(id: String, actionId: String, _ request: MedusaContracts2.Admin.OrderEdits.ShippingMethod.Request.Update) async throws(Medusa.Failure) -> Medusa.AdminOrderEditPreviewResponse
            func delete(id: String, actionId: String) async throws(Medusa.Failure) -> Medusa.AdminOrderEditPreviewResponse
        }
    }
}

extension MedusaContracts2.Admin.OrderEdits.ShippingMethod: HTTP.Interface {}

extension MedusaContracts2.Admin.OrderEdits.ShippingMethod.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/order-edits"
        \.id
        "shipping-method"
        HTTP.Body.json(MedusaContracts2.Admin.OrderEdits.ShippingMethod.Request.Create.self)
    }
}

extension MedusaContracts2.Admin.OrderEdits.ShippingMethod.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/order-edits"
        \.id
        "shipping-method"
        \.actionId
        HTTP.Body.json(MedusaContracts2.Admin.OrderEdits.ShippingMethod.Request.Update.self)
    }
}

extension MedusaContracts2.Admin.OrderEdits.ShippingMethod.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "admin/order-edits"
        \.id
        "shipping-method"
        \.actionId
    }
}

extension MedusaContracts2.Admin.OrderEdits.ShippingMethod {
    public enum Request {}
}

extension MedusaContracts2.Admin.OrderEdits.ShippingMethod.Request {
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

extension MedusaContracts2.Admin.OrderEdits.ShippingMethod.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var customAmount: Double?
        public var internalNote: String?
        public var metadata: JSON?

        public init(customAmount: Double? = nil, internalNote: String? = nil, metadata: JSON? = nil) {
            self.customAmount = customAmount
            self.internalNote = internalNote
            self.metadata = metadata
        }
    }
}
