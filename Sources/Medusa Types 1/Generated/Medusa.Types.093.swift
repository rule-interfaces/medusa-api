public import JSON
public import JSON_Macros

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminPropertyLabelResponse: Hashable, Sendable, JSON.Coded {
        public var propertyLabel: Medusa.AdminPropertyLabel

        public init(propertyLabel: Medusa.AdminPropertyLabel) {
            self.propertyLabel = propertyLabel
        }
    }
}
