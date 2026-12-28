public import HTTP
public import HTTP_Router_Interface
import IETF_RFC_9110
public import Interface
public import Medusa_Types

extension MedusaContracts2.Admin.DraftOrders {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Edit: Edit.Interface, Sendable {
        public protocol Interface {
            var confirm: MedusaContracts2.Admin.DraftOrders.Edit.Confirm { get }
            var items: MedusaContracts2.Admin.DraftOrders.Edit.Items { get }
            var promotions: MedusaContracts2.Admin.DraftOrders.Edit.Promotions { get }
            var request: MedusaContracts2.Admin.DraftOrders.Edit.Request { get }
            var shippingMethods: MedusaContracts2.Admin.DraftOrders.Edit.ShippingMethods { get }
            func create(id: String) async throws(Medusa.Failure)
            func delete(id: String) async throws(Medusa.Failure)
        }
    }
}

extension MedusaContracts2.Admin.DraftOrders.Edit: HTTP.Interface {}

extension MedusaContracts2.Admin.DraftOrders.Edit.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/draft-orders"
        \.id
        "edit"
    }
}

extension MedusaContracts2.Admin.DraftOrders.Edit.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "admin/draft-orders"
        \.id
        "edit"
    }
}
