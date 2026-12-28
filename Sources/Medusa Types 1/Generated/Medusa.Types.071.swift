import Coder_Macros
public import JSON
public import JSON_Macros

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminImportProductResponse: Hashable, Sendable, JSON.Coded {
        public var transactionId: String
        public var summary: Medusa.AdminImportProductResponse.Summary

        public init(transactionId: String, summary: Medusa.AdminImportProductResponse.Summary) {
            self.transactionId = transactionId
            self.summary = summary
        }
    }
}

extension Medusa.AdminImportProductResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Summary: Hashable, Sendable, JSON.Coded {
        @Named("toCreate")
        public var toCreate: Double
        @Named("toUpdate")
        public var toUpdate: Double

        public init(toCreate: Double, toUpdate: Double) {
            self.toCreate = toCreate
            self.toUpdate = toUpdate
        }
    }
}
