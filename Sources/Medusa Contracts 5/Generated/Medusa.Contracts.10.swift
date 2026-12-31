public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Medusa_Types
public import Medusa_Types_1
public import Medusa_Types_2

extension MedusaContracts5.Admin.Translations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Batch: Batch.Interface, Sendable {
        public protocol Interface {
            func create(_ request: MedusaContracts5.Admin.Translations.Batch.Request.Create) async throws(Medusa.Failure) -> Medusa.AdminTranslationsBatchResponse
        }
    }
}

extension MedusaContracts5.Admin.Translations.Batch: HTTP.Interface {}

extension MedusaContracts5.Admin.Translations.Batch.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/translations/batch"
        HTTP.Body.json(MedusaContracts5.Admin.Translations.Batch.Request.Create.self)
    }
}

extension MedusaContracts5.Admin.Translations.Batch {
    public enum Request {}
}

extension MedusaContracts5.Admin.Translations.Batch.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var create: [Medusa.AdminCreateTranslation]?
        public var update: [Medusa.AdminUpdateTranslation]?
        public var delete: [String]?

        public init(create: [Medusa.AdminCreateTranslation]? = nil, update: [Medusa.AdminUpdateTranslation]? = nil, delete: [String]? = nil) {
            self.create = create
            self.update = update
            self.delete = delete
        }
    }
}
