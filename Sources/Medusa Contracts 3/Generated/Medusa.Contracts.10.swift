public import HTTP
public import HTTP_Router_Interface
public import Interface

extension MedusaContracts3.Admin.Orders {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PaymentSessions: PaymentSessions.Interface, Sendable {
        public protocol Interface {
            var authorize: MedusaContracts3.Admin.Orders.PaymentSessions.Authorize { get }
        }
    }
}

extension MedusaContracts3.Admin.Orders.PaymentSessions: HTTP.Interface {}
