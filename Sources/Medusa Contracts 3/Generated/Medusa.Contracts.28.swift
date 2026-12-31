public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Medusa_Types
public import Medusa_Types_1

extension MedusaContracts3.Admin.Products {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Import: Import.Interface, Sendable {
        public protocol Interface {
            func create(_ request: MedusaContracts3.Admin.Products.Import.Request.Create) async throws(Medusa.Failure) -> Medusa.AdminImportProductResponse
            func confirm(transactionId: String) async throws(Medusa.Failure)
        }
    }
}

extension MedusaContracts3.Admin.Products.Import: HTTP.Interface {}

extension MedusaContracts3.Admin.Products.Import.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/products/import"
        HTTP.Body.json(MedusaContracts3.Admin.Products.Import.Request.Create.self)
    }
}

extension MedusaContracts3.Admin.Products.Import.Confirm: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/products/import"
        \.transactionId
        "confirm"
    }
}

extension MedusaContracts3.Admin.Products.Import {
    public enum Request {}
}

extension MedusaContracts3.Admin.Products.Import.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var file: JSON

        public init(file: JSON) {
            self.file = file
        }
    }
}
