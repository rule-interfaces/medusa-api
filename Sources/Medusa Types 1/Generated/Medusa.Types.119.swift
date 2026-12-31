public import JSON
public import JSON_Macros

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminCreateTaxRateRule: Hashable, Sendable, JSON.Coded {
        public var reference: String
        public var referenceId: String

        public init(reference: String, referenceId: String) {
            self.reference = reference
            self.referenceId = referenceId
        }
    }
}
