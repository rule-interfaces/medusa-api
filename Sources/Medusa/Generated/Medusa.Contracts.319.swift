public import HTTP
public import HTTP_Router_Interface
import Medusa_Contracts_5
public import Medusa_Types
public import Medusa_Types_1

extension Medusa.Path.Admin.WorkflowTransaction {
    public struct Subscribe: Sendable {
        package let contract: MedusaContracts.API
        package let workflowId: String
        package let transactionId: String
    }
}

extension Medusa.Path.Admin.WorkflowTransaction {
    public var subscribe: Medusa.Path.Admin.WorkflowTransaction.Subscribe { .init(contract: contract, workflowId: workflowId, transactionId: transactionId) }
}

extension Medusa.Path.Admin.WorkflowTransaction.Subscribe {
    public func get() async throws(Medusa.Failure) -> HTTP.Stream<Medusa.WorkflowExecutionEvent, Medusa.Failure> {
        try await self.contract.admin.workflowsExecutions.subscribe.get(workflowId: self.workflowId, transactionId: self.transactionId)
    }
}
