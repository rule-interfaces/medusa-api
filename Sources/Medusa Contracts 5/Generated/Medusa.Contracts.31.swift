public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Medusa_Types
public import Medusa_Types_1

extension MedusaContracts5.Admin.Views.Configurations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Active: Active.Interface, Sendable {
        public protocol Interface {
            func get(
                entity: String,
                _ query: MedusaContracts5.Admin.Views.Configurations.Active.Request.GetQuery
            ) async throws(Medusa.Failure) -> MedusaContracts5.Admin.Views.Configurations.Active.Reply.Get
            func update(
                entity: String,
                _ request: MedusaContracts5.Admin.Views.Configurations.Active.Request.Update
            ) async throws(Medusa.Failure) -> MedusaContracts5.Admin.Views.Configurations.Active.Reply.Update
        }
    }
}

extension MedusaContracts5.Admin.Views.Configurations.Active: HTTP.Interface {}

extension MedusaContracts5.Admin.Views.Configurations.Active.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/views"
        \.entity
        "configurations/active"
        HTTP.Query.form(MedusaContracts5.Admin.Views.Configurations.Active.Request.GetQuery.self)
    }
}

extension MedusaContracts5.Admin.Views.Configurations.Active.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/views"
        \.entity
        "configurations/active"
        HTTP.Body.json(MedusaContracts5.Admin.Views.Configurations.Active.Request.Update.self)
    }
}

extension MedusaContracts5.Admin.Views.Configurations.Active {
    public enum Request {}
}

extension MedusaContracts5.Admin.Views.Configurations.Active.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension MedusaContracts5.Admin.Views.Configurations.Active.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var viewConfigurationId: String

        public init(viewConfigurationId: String) {
            self.viewConfigurationId = viewConfigurationId
        }
    }
}

extension MedusaContracts5.Admin.Views.Configurations.Active {
    public enum Reply {}
}

extension MedusaContracts5.Admin.Views.Configurations.Active.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var viewConfiguration: Medusa.AdminViewConfiguration
        public var isDefaultActive: Bool?
        public var defaultType: MedusaContracts5.Admin.Views.Configurations.Active.Reply.Get.DefaultType?

        public init(viewConfiguration: Medusa.AdminViewConfiguration, isDefaultActive: Bool? = nil, defaultType: MedusaContracts5.Admin.Views.Configurations.Active.Reply.Get.DefaultType? = nil) {
            self.viewConfiguration = viewConfiguration
            self.isDefaultActive = isDefaultActive
            self.defaultType = defaultType
        }
    }
}

extension MedusaContracts5.Admin.Views.Configurations.Active.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var success: Bool

        public init(success: Bool) {
            self.success = success
        }
    }
}

extension MedusaContracts5.Admin.Views.Configurations.Active.Reply.Get.DefaultType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "code": .code
            case "system": .system
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .code: "code"
        case .system: "system"
        case .other(let value): value
        }
    }
}

extension MedusaContracts5.Admin.Views.Configurations.Active.Reply.Get {
    public enum DefaultType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case code
        case system
        case other(String)
    }
}
