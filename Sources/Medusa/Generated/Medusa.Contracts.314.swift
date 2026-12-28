public import Medusa_Contracts_5
public import Medusa_Types

extension Medusa.Path.Admin.Workflow.Compensation {
    public struct Retry: Sendable {
        package let contract: MedusaContracts.API
        package let workflowId: String
    }
}

extension Medusa.Path.Admin.Workflow.Compensation {
    public var retry: Medusa.Path.Admin.Workflow.Compensation.Retry { .init(contract: contract, workflowId: workflowId) }
}

extension Medusa.Path.Admin.Workflow.Compensation.Retry {
    public func create(transactionId: String) async throws(Medusa.Failure) -> MedusaContracts5.Admin.WorkflowsExecutions.Compensation.Retry.Reply.Create {
        try await self.contract.admin.workflowsExecutions.compensation.retry.create(
            workflowId: self.workflowId,
            MedusaContracts5.Admin.WorkflowsExecutions.Compensation.Retry.Request.Create(transactionId: transactionId)
        )
    }
}
