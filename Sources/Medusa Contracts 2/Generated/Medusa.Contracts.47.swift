public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Medusa_Types
public import Medusa_Types_1

extension MedusaContracts2.Admin.Layouts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Configuration: Configuration.Interface, Sendable {
        public protocol Interface {
            func get(zone: String) async throws(Medusa.Failure) -> Medusa.AdminLayoutConfigurationResponse
            func update(zone: String, _ request: MedusaContracts2.Admin.Layouts.Configuration.Request.Update) async throws(Medusa.Failure) -> Medusa.AdminLayoutConfigurationResponse
            func delete(zone: String) async throws(Medusa.Failure) -> MedusaContracts2.Admin.Layouts.Configuration.Reply.Delete
        }
    }
}

extension MedusaContracts2.Admin.Layouts.Configuration: HTTP.Interface {}

extension MedusaContracts2.Admin.Layouts.Configuration.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/layouts"
        \.zone
        "configuration"
    }
}

extension MedusaContracts2.Admin.Layouts.Configuration.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/layouts"
        \.zone
        "configuration"
        HTTP.Body.json(MedusaContracts2.Admin.Layouts.Configuration.Request.Update.self)
    }
}

extension MedusaContracts2.Admin.Layouts.Configuration.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "admin/layouts"
        \.zone
        "configuration"
    }
}

extension MedusaContracts2.Admin.Layouts.Configuration {
    public enum Request {}
}

extension MedusaContracts2.Admin.Layouts.Configuration.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var configuration: MedusaContracts2.Admin.Layouts.Configuration.Request.Update.Configuration
        public var isDefault: Bool?

        public init(configuration: MedusaContracts2.Admin.Layouts.Configuration.Request.Update.Configuration, isDefault: Bool? = nil) {
            self.configuration = configuration
            self.isDefault = isDefault
        }
    }
}

extension MedusaContracts2.Admin.Layouts.Configuration {
    public enum Reply {}
}

extension MedusaContracts2.Admin.Layouts.Configuration.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var success: Bool

        public init(success: Bool) {
            self.success = success
        }
    }
}

extension MedusaContracts2.Admin.Layouts.Configuration.Request.Update.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Widgets: Hashable, Sendable, JSON.Coded {
        public var hidden: Bool?
        public var section: String?
        public var order: Double?

        public init(hidden: Bool? = nil, section: String? = nil, order: Double? = nil) {
            self.hidden = hidden
            self.section = section
            self.order = order
        }
    }
}

extension MedusaContracts2.Admin.Layouts.Configuration.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Configuration: Hashable, Sendable, JSON.Coded {
        public var widgets: [String: MedusaContracts2.Admin.Layouts.Configuration.Request.Update.Configuration.Widgets]

        public init(widgets: [String: MedusaContracts2.Admin.Layouts.Configuration.Request.Update.Configuration.Widgets]) {
            self.widgets = widgets
        }
    }
}
