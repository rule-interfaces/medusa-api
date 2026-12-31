public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Medusa_Types
public import Medusa_Types_2

extension MedusaContracts3.Admin.Orders.PaymentSessions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Authorize: Authorize.Interface, Sendable {
        public protocol Interface {
            func create(id: String, _ request: MedusaContracts3.Admin.Orders.PaymentSessions.Authorize.Request.Create) async throws(Medusa.Failure) -> Medusa.AdminAuthorizeOrderPaymentSessionResponse
        }
    }
}

extension MedusaContracts3.Admin.Orders.PaymentSessions.Authorize: HTTP.Interface {}

extension MedusaContracts3.Admin.Orders.PaymentSessions.Authorize.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/orders"
        \.id
        "payment-sessions/authorize"
        HTTP.Body.json(MedusaContracts3.Admin.Orders.PaymentSessions.Authorize.Request.Create.self)
    }
}

extension MedusaContracts3.Admin.Orders.PaymentSessions.Authorize {
    public enum Request {}
}

extension MedusaContracts3.Admin.Orders.PaymentSessions.Authorize.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var paymentSessionId: String

        public init(paymentSessionId: String) {
            self.paymentSessionId = paymentSessionId
        }
    }
}
