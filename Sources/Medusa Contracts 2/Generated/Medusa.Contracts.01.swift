public import HTTP
public import HTTP_Router_Interface
import IETF_RFC_9110
public import Interface
public import Medusa_Types

extension MedusaContracts2.Admin.DraftOrders.Edit {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Confirm: Confirm.Interface, Sendable {
        public protocol Interface {
            func create(id: String) async throws(Medusa.Failure)
        }
    }
}

extension MedusaContracts2.Admin.DraftOrders.Edit.Confirm: HTTP.Interface {}

extension MedusaContracts2.Admin.DraftOrders.Edit.Confirm.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/draft-orders"
        \.id
        "edit/confirm"
    }
}
