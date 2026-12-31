public import JSON
public import JSON_Macros

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BaseRuleOperatorOptions: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var value: String
        public var label: String

        public init(id: String, value: String, label: String) {
            self.id = id
            self.value = value
            self.label = label
        }
    }
}
