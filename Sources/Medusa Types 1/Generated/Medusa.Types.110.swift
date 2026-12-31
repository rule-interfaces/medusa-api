public import JSON
public import JSON_Macros

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminCreateShippingOptionType: Hashable, Sendable, JSON.Coded {
        public var label: String
        public var code: String
        public var description: String?

        public init(label: String, code: String, description: String? = nil) {
            self.label = label
            self.code = code
            self.description = description
        }
    }
}
