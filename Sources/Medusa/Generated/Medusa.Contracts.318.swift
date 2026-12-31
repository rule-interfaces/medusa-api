import Medusa_Contracts_5
public import Medusa_Types
public import Medusa_Types_2

extension Medusa.Path.Admin {
    public struct WorkflowTransaction: Sendable {
        package let contract: MedusaContracts.API
        package let workflowId: String
        package let transactionId: String
    }
}

extension Medusa.Path.Admin {
    public func workflowTransaction(_ workflowId: String, _ transactionId: String) -> Medusa.Path.Admin.WorkflowTransaction {
        .init(contract: contract, workflowId: workflowId, transactionId: transactionId)
    }
}

extension Medusa.Path.Admin.WorkflowTransaction {
    public func get(fields: String? = nil) async throws(Medusa.Failure) -> Medusa.AdminWorkflowExecutionResponse {
        try await self.contract.admin.workflowsExecutions.get(
            workflowId: self.workflowId,
            transactionId: self.transactionId,
            MedusaContracts5.Admin.WorkflowsExecutions.Request.GetWorkflowIdQuery(fields: fields)
        )
    }
}
