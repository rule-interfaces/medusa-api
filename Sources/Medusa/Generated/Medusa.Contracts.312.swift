public import JSON
public import Medusa_Contracts_5
public import Medusa_Types

extension Medusa.Path.Admin {
    public struct Workflow: Sendable {
        package let contract: MedusaContracts.API
        package let workflowId: String
    }
}

extension Medusa.Path.Admin {
    public func workflow(_ workflowId: String) -> Medusa.Path.Admin.Workflow { .init(contract: contract, workflowId: workflowId) }
}

extension Medusa.Path.Admin.Workflow {
    public func cancel(transactionId: String) async throws(Medusa.Failure) -> MedusaContracts5.Admin.WorkflowsExecutions.Reply.Cancel {
        try await self.contract.admin.workflowsExecutions.cancel(workflowId: self.workflowId, MedusaContracts5.Admin.WorkflowsExecutions.Request.Cancel(transactionId: transactionId))
    }

    public func run(input: JSON? = nil, transactionId: String? = nil) async throws(Medusa.Failure) -> MedusaContracts5.Admin.WorkflowsExecutions.Reply.Run {
        try await self.contract.admin.workflowsExecutions.run(workflowId: self.workflowId, MedusaContracts5.Admin.WorkflowsExecutions.Request.Run(input: input, transactionId: transactionId))
    }
}
