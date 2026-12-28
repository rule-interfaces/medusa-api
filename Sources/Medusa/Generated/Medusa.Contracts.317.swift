public import JSON
public import Medusa_Contracts_5
public import Medusa_Types

extension Medusa.Path.Admin.Workflow.Steps {
    public struct Success: Sendable {
        package let contract: MedusaContracts.API
        package let workflowId: String
    }
}

extension Medusa.Path.Admin.Workflow.Steps {
    public var success: Medusa.Path.Admin.Workflow.Steps.Success { .init(contract: contract, workflowId: workflowId) }
}

extension Medusa.Path.Admin.Workflow.Steps.Success {
    public func create(
        transactionId: String,
        stepId: String,
        response: JSON? = nil,
        compensateInput: JSON? = nil,
        action: MedusaContracts5.Admin.WorkflowsExecutions.Steps.Success.Request.Create.Action? = nil
    ) async throws(Medusa.Failure) -> MedusaContracts5.Admin.WorkflowsExecutions.Steps.Success.Reply.Create {
        try await self.contract.admin.workflowsExecutions.steps.success.create(
            workflowId: self.workflowId,
            MedusaContracts5.Admin.WorkflowsExecutions.Steps.Success.Request.Create(transactionId: transactionId, stepId: stepId, response: response, compensateInput: compensateInput, action: action)
        )
    }
}
