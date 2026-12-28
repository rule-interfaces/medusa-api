public import JSON
public import JSON_Macros

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminIndexDetailsResponse: Hashable, Sendable, JSON.Coded {
        public var metadata: [Medusa.IndexInfo]

        public init(metadata: [Medusa.IndexInfo]) {
            self.metadata = metadata
        }
    }
}

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminExportInventoryItemResponse: Hashable, Sendable, JSON.Coded {
        public var transactionId: String

        public init(transactionId: String) {
            self.transactionId = transactionId
        }
    }
}
