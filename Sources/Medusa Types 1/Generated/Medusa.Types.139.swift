public import JSON
public import JSON_Macros

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowExecutionEvent: Hashable, Sendable, JSON.Coded {
        public var eventType: String
        public var workflowId: String
        public var transactionId: String?
        public var step: JSON?
        public var response: JSON?
        public var result: JSON?
        public var errors: [JSON]?

        public init(eventType: String, workflowId: String, transactionId: String? = nil, step: JSON? = nil, response: JSON? = nil, result: JSON? = nil, errors: [JSON]? = nil) {
            self.eventType = eventType
            self.workflowId = workflowId
            self.transactionId = transactionId
            self.step = step
            self.response = response
            self.result = result
            self.errors = errors
        }
    }
}
