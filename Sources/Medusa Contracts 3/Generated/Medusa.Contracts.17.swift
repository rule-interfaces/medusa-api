public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Medusa_Types
public import Medusa_Types_1

extension MedusaContracts3.Admin.PriceLists {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Prices: Prices.Interface, Sendable {
        public protocol Interface {
            var batch: MedusaContracts3.Admin.PriceLists.Prices.Batch { get }
            func list(id: String, _ query: MedusaContracts3.Admin.PriceLists.Prices.Request.ListQuery) async throws(Medusa.Failure) -> Medusa.AdminPriceListPriceListResponse
        }
    }
}

extension MedusaContracts3.Admin.PriceLists.Prices: HTTP.Interface {}

extension MedusaContracts3.Admin.PriceLists.Prices.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/price-lists"
        \.id
        "prices"
        HTTP.Query.form(MedusaContracts3.Admin.PriceLists.Prices.Request.ListQuery.self)
    }
}

extension MedusaContracts3.Admin.PriceLists.Prices {
    public enum Request {}
}

extension MedusaContracts3.Admin.PriceLists.Prices.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}
