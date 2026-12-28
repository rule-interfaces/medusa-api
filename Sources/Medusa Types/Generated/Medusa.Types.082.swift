public import JSON
public import JSON_Macros
public import Medusa_Types_1

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminWorkflowExecutionResponse: Hashable, Sendable, JSON.Coded {
        public var workflowExecution: Medusa.AdminWorkflowExecution

        public init(workflowExecution: Medusa.AdminWorkflowExecution) {
            self.workflowExecution = workflowExecution
        }
    }
}
