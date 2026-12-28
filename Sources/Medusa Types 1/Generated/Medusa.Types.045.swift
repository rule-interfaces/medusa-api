public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminLayoutConfiguration: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var zone: String
        public var userId: String
        public var isSystemDefault: Bool
        public var configuration: Medusa.AdminLayoutConfiguration.Configuration
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(
            id: String,
            zone: String,
            userId: String,
            isSystemDefault: Bool,
            configuration: Medusa.AdminLayoutConfiguration.Configuration,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        ) {
            self.id = id
            self.zone = zone
            self.userId = userId
            self.isSystemDefault = isSystemDefault
            self.configuration = configuration
            self.createdAt = createdAt
            self.updatedAt = updatedAt
        }
    }
}

extension Medusa.AdminLayoutConfiguration.Configuration {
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

extension Medusa.AdminLayoutConfiguration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Configuration: Hashable, Sendable, JSON.Coded {
        public var widgets: [String: Medusa.AdminLayoutConfiguration.Configuration.Widgets]

        public init(widgets: [String: Medusa.AdminLayoutConfiguration.Configuration.Widgets]) {
            self.widgets = widgets
        }
    }
}
