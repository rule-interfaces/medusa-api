public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Medusa_Types
public import Medusa_Types_1

extension MedusaContracts5.Admin.Translations.Settings {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Batch: Batch.Interface, Sendable {
        public protocol Interface {
            func create(_ request: MedusaContracts5.Admin.Translations.Settings.Batch.Request.Create) async throws(Medusa.Failure) -> Medusa.AdminBatchTranslationSettingsResponse
        }
    }
}

extension MedusaContracts5.Admin.Translations.Settings.Batch: HTTP.Interface {}

extension MedusaContracts5.Admin.Translations.Settings.Batch.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/translations/settings/batch"
        HTTP.Body.json(MedusaContracts5.Admin.Translations.Settings.Batch.Request.Create.self)
    }
}

extension MedusaContracts5.Admin.Translations.Settings.Batch {
    public enum Request {}
}

extension MedusaContracts5.Admin.Translations.Settings.Batch.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var create: [Medusa.AdminCreateTranslationSettings]?
        public var update: [Medusa.AdminUpdateTranslationSettings]?
        public var delete: [String]?

        public init(create: [Medusa.AdminCreateTranslationSettings]? = nil, update: [Medusa.AdminUpdateTranslationSettings]? = nil, delete: [String]? = nil) {
            self.create = create
            self.update = update
            self.delete = delete
        }
    }
}
