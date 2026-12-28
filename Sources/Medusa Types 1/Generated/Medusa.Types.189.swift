public import JSON
public import JSON_Macros

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BasePromotionRuleValue: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var value: String?

        public init(id: String, value: String? = nil) {
            self.id = id
            self.value = value
        }
    }
}
