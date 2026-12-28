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

extension MedusaContracts5.Admin.Translations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Settings: Settings.Interface, Sendable {
        public protocol Interface {
            var batch: MedusaContracts5.Admin.Translations.Settings.Batch { get }
            func get(_ query: MedusaContracts5.Admin.Translations.Settings.Request.GetQuery) async throws(Medusa.Failure) -> Medusa.AdminTranslationSettingsResponse
        }
    }
}

extension MedusaContracts5.Admin.Translations.Settings: HTTP.Interface {}

extension MedusaContracts5.Admin.Translations.Settings.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/translations/settings"
        HTTP.Query.form(MedusaContracts5.Admin.Translations.Settings.Request.GetQuery.self)
    }
}

extension MedusaContracts5.Admin.Translations.Settings {
    public enum Request {}
}

extension MedusaContracts5.Admin.Translations.Settings.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var entityType: String?
        public var isActive: Bool?

        public init(entityType: String? = nil, isActive: Bool? = nil) {
            self.entityType = entityType
            self.isActive = isActive
        }
    }
}
