public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Medusa_Types
public import Medusa_Types_1

extension MedusaContracts4.Admin.Products {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Imports: Imports.Interface, Sendable {
        public protocol Interface {
            func create(_ request: MedusaContracts4.Admin.Products.Imports.Request.Create) async throws(Medusa.Failure) -> Medusa.AdminImportProductResponse
            func confirm(transactionId: String) async throws(Medusa.Failure)
        }
    }
}

extension MedusaContracts4.Admin.Products.Imports: HTTP.Interface {}

extension MedusaContracts4.Admin.Products.Imports.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/products/imports"
        HTTP.Body.json(MedusaContracts4.Admin.Products.Imports.Request.Create.self)
    }
}

extension MedusaContracts4.Admin.Products.Imports.Confirm: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/products/imports"
        \.transactionId
        "confirm"
    }
}

extension MedusaContracts4.Admin.Products.Imports {
    public enum Request {}
}

extension MedusaContracts4.Admin.Products.Imports.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var fileKey: String
        public var originalname: String
        public var `extension`: String
        public var size: Double
        public var mimeType: String

        public init(fileKey: String, originalname: String, extension: String, size: Double, mimeType: String) {
            self.fileKey = fileKey
            self.originalname = originalname
            self.`extension` = `extension`
            self.size = size
            self.mimeType = mimeType
        }
    }
}
