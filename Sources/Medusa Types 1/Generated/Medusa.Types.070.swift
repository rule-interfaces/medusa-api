public import JSON
public import JSON_Macros

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminExportProductResponse: Hashable, Sendable, JSON.Coded {
        public var transactionId: String

        public init(transactionId: String) {
            self.transactionId = transactionId
        }
    }
}
