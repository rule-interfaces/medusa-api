public import JSON
public import Medusa_Contracts_5
public import Medusa_Types

extension Medusa.Path.Admin.Workflow.Steps {
    public struct Failure: Sendable {
        package let contract: MedusaContracts.API
        package let workflowId: String
    }
}

extension Medusa.Path.Admin.Workflow.Steps {
    public var failure: Medusa.Path.Admin.Workflow.Steps.Failure { .init(contract: contract, workflowId: workflowId) }
}

extension Medusa.Path.Admin.Workflow.Steps.Failure {
    public func create(
        transactionId: String,
        stepId: String,
        response: JSON? = nil,
        compensateInput: JSON? = nil,
        action: MedusaContracts5.Admin.WorkflowsExecutions.Steps.Failure.Request.Create.Action? = nil
    ) async throws(Medusa.Failure) -> MedusaContracts5.Admin.WorkflowsExecutions.Steps.Failure.Reply.Create {
        try await self.contract.admin.workflowsExecutions.steps.failure.create(
            workflowId: self.workflowId,
            MedusaContracts5.Admin.WorkflowsExecutions.Steps.Failure.Request.Create(transactionId: transactionId, stepId: stepId, response: response, compensateInput: compensateInput, action: action)
        )
    }
}
