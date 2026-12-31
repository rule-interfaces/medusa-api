public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Medusa_Types
public import Medusa_Types_2

extension MedusaContracts3.Admin.Orders {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PaymentSessions: PaymentSessions.Interface, Sendable {
        public protocol Interface {
            var authorize: MedusaContracts3.Admin.Orders.PaymentSessions.Authorize { get }
        }
    }
}

extension MedusaContracts3.Admin.Orders.PaymentSessions: HTTP.Interface {}

extension MedusaContracts3.Admin.Orders {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Preview: Preview.Interface, Sendable {
        public protocol Interface {
            func get(id: String) async throws(Medusa.Failure) -> Medusa.AdminOrderPreviewResponse
        }
    }
}

extension MedusaContracts3.Admin.Orders.Preview: HTTP.Interface {}

extension MedusaContracts3.Admin.Orders.Preview.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/orders"
        \.id
        "preview"
    }
}
