public import JSON
public import JSON_Macros
public import Medusa_Types_1

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminViewsEntityColumnsResponse: Hashable, Sendable, JSON.Coded {
        public var columns: [Medusa.AdminColumn]

        public init(columns: [Medusa.AdminColumn]) {
            self.columns = columns
        }
    }
}

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminViewConfigurationResponse: Hashable, Sendable, JSON.Coded {
        public var viewConfiguration: Medusa.AdminViewConfiguration

        public init(viewConfiguration: Medusa.AdminViewConfiguration) {
            self.viewConfiguration = viewConfiguration
        }
    }
}
