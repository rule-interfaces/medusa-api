public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Medusa_Types
public import Medusa_Types_2

extension MedusaContracts5.Admin.Views {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Columns: Columns.Interface, Sendable {
        public protocol Interface {
            func get(entity: String) async throws(Medusa.Failure) -> Medusa.AdminViewsEntityColumnsResponse
        }
    }
}

extension MedusaContracts5.Admin.Views.Columns: HTTP.Interface {}

extension MedusaContracts5.Admin.Views.Columns.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/views"
        \.entity
        "columns"
    }
}
