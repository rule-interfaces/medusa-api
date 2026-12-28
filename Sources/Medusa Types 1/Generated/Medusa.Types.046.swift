public import JSON
public import JSON_Macros

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminLayoutConfigurationResponse: Hashable, Sendable, JSON.Coded {
        public var personalConfiguration: Medusa.AdminLayoutConfiguration
        public var defaultConfiguration: Medusa.AdminLayoutConfiguration
        public var activeScope: Medusa.AdminLayoutConfigurationResponse.ActiveScope

        public init(personalConfiguration: Medusa.AdminLayoutConfiguration, defaultConfiguration: Medusa.AdminLayoutConfiguration, activeScope: Medusa.AdminLayoutConfigurationResponse.ActiveScope) {
            self.personalConfiguration = personalConfiguration
            self.defaultConfiguration = defaultConfiguration
            self.activeScope = activeScope
        }
    }
}

extension Medusa.AdminLayoutConfigurationResponse.ActiveScope {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "default": .`default`
            case "personal": .personal
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`default`: "default"
        case .personal: "personal"
        case .other(let value): value
        }
    }
}

extension Medusa.AdminLayoutConfigurationResponse {
    public enum ActiveScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `default`
        case personal
        case other(String)
    }
}
