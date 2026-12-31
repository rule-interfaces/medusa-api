import Medusa_Contracts_5
public import Medusa_Types
public import Medusa_Types_2

extension Medusa.Path.Admin {
    public struct WorkflowExecution: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Admin {
    public func workflowExecution(_ id: String) -> Medusa.Path.Admin.WorkflowExecution { .init(contract: contract, id: id) }
}

extension Medusa.Path.Admin.WorkflowExecution {
    public func get(fields: String? = nil) async throws(Medusa.Failure) -> Medusa.AdminWorkflowExecutionResponse {
        try await self.contract.admin.workflowsExecutions.get(id: self.id, MedusaContracts5.Admin.WorkflowsExecutions.Request.GetIdQuery(fields: fields))
    }
}
