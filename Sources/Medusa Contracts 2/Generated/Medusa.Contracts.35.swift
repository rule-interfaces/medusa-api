public import HTTP
public import HTTP_Router_Interface
import IETF_RFC_9110
public import Interface
public import Medusa_Types

extension MedusaContracts2.Admin.GiftCards {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Orders: Orders.Interface, Sendable {
        public protocol Interface {
            func get(id: String) async throws(Medusa.Failure)
        }
    }
}

extension MedusaContracts2.Admin.GiftCards.Orders: HTTP.Interface {}

extension MedusaContracts2.Admin.GiftCards.Orders.Get: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/gift-cards"
        \.id
        "orders"
    }
}
