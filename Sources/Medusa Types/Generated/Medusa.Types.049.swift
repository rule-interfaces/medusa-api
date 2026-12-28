public import JSON
public import JSON_Macros
public import Medusa_Types_1

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminRuleAttributeOption: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var value: String
        public var label: String
        public var operators: [Medusa.BaseRuleOperatorOptions]

        public init(id: String, value: String, label: String, operators: [Medusa.BaseRuleOperatorOptions]) {
            self.id = id
            self.value = value
            self.label = label
            self.operators = operators
        }
    }
}
