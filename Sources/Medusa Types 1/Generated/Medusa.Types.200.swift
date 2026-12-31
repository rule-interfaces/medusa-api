import Coder_Macros
public import JSON
public import JSON_Macros

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminEntityInfo: Hashable, Sendable, JSON.Coded {
        public var name: String
        @Named("pluralName")
        public var pluralName: String
        public var module: String
        @Named("propertyCount")
        public var propertyCount: Double
        @Named("hasOverrides")
        public var hasOverrides: Bool

        public init(name: String, pluralName: String, module: String, propertyCount: Double, hasOverrides: Bool) {
            self.name = name
            self.pluralName = pluralName
            self.module = module
            self.propertyCount = propertyCount
            self.hasOverrides = hasOverrides
        }
    }
}
