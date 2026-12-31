public import HTTP
public import HTTP_Router_Interface
import Medusa_Contracts_5
public import Medusa_Types
public import Medusa_Types_1

extension Medusa.Path.Admin.Workflow {
    public struct Subscribe: Sendable {
        package let contract: MedusaContracts.API
        package let workflowId: String
    }
}

extension Medusa.Path.Admin.Workflow {
    public var subscribe: Medusa.Path.Admin.Workflow.Subscribe { .init(contract: contract, workflowId: workflowId) }
}

extension Medusa.Path.Admin.Workflow.Subscribe {
    public func get() async throws(Medusa.Failure) -> HTTP.Stream<Medusa.WorkflowExecutionEvent, Medusa.Failure> {
        try await self.contract.admin.workflowsExecutions.subscribe.get(workflowId: self.workflowId)
    }
}
