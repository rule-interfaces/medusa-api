public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Medusa_Types
public import Medusa_Types_1

extension MedusaContracts2.Admin.FulfillmentProviders {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Options: Options.Interface, Sendable {
        public protocol Interface {
            func list(id: String) async throws(Medusa.Failure) -> Medusa.AdminFulfillmentProviderOptionsListResponse
        }
    }
}

extension MedusaContracts2.Admin.FulfillmentProviders.Options: HTTP.Interface {}

extension MedusaContracts2.Admin.FulfillmentProviders.Options.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/fulfillment-providers"
        \.id
        "options"
    }
}
