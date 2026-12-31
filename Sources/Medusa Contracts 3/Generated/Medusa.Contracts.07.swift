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

extension MedusaContracts3.Admin.Orders {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ShippingOptions: ShippingOptions.Interface, Sendable {
        public protocol Interface {
            func get(id: String, _ query: MedusaContracts3.Admin.Orders.ShippingOptions.Request.GetQuery) async throws(Medusa.Failure) -> MedusaContracts3.Admin.Orders.ShippingOptions.Reply.Get
        }
    }
}

extension MedusaContracts3.Admin.Orders.ShippingOptions: HTTP.Interface {}

extension MedusaContracts3.Admin.Orders.ShippingOptions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/orders"
        \.id
        "shipping-options"
        HTTP.Query.form(MedusaContracts3.Admin.Orders.ShippingOptions.Request.GetQuery.self)
    }
}

extension MedusaContracts3.Admin.Orders.ShippingOptions {
    public enum Request {}
}

extension MedusaContracts3.Admin.Orders.ShippingOptions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var isReturn: Bool?
        public var stockLocationId: String?
        public var shippingProfileId: String?

        public init(isReturn: Bool? = nil, stockLocationId: String? = nil, shippingProfileId: String? = nil) {
            self.isReturn = isReturn
            self.stockLocationId = stockLocationId
            self.shippingProfileId = shippingProfileId
        }
    }
}

extension MedusaContracts3.Admin.Orders.ShippingOptions {
    public enum Reply {}
}

extension MedusaContracts3.Admin.Orders.ShippingOptions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var shippingOptions: [JSON]

        public init(shippingOptions: [JSON]) {
            self.shippingOptions = shippingOptions
        }
    }
}
