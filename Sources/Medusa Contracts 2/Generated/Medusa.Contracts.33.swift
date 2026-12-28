public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Medusa_Types
public import Medusa_Types_1

extension MedusaContracts2.Admin {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct FulfillmentSets: FulfillmentSets.Interface, Sendable {
        public protocol Interface {
            var serviceZones: MedusaContracts2.Admin.FulfillmentSets.ServiceZones { get }
            func delete(id: String) async throws(Medusa.Failure) -> Medusa.AdminFulfillmentSetDeleteResponse
        }
    }
}

extension MedusaContracts2.Admin.FulfillmentSets: HTTP.Interface {}

extension MedusaContracts2.Admin.FulfillmentSets.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "admin/fulfillment-sets"
        \.id
    }
}
