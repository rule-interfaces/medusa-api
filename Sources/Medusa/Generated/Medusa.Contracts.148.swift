public import Medusa_Contracts_5
public import Medusa_Types

extension Medusa.Path.Admin {
    public struct WorkflowsExecutions: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Admin {
    public var workflowsExecutions: Medusa.Path.Admin.WorkflowsExecutions { .init(contract: contract) }
}

extension Medusa.Path.Admin.WorkflowsExecutions {
    public func list(
        fields: String? = nil,
        offset: Double? = nil,
        limit: Double? = nil,
        order: String? = nil,
        transactionId: MedusaContracts5.Admin.WorkflowsExecutions.Request.ListQuery.TransactionId? = nil,
        workflowId: MedusaContracts5.Admin.WorkflowsExecutions.Request.ListQuery.WorkflowId? = nil,
        q: String? = nil,
        withDeleted: Bool? = nil,
        state: MedusaContracts5.Admin.WorkflowsExecutions.Request.ListQuery.State? = nil,
        createdAt: MedusaContracts5.Admin.WorkflowsExecutions.Request.ListQuery.CreatedAt? = nil,
        status: MedusaContracts5.Admin.WorkflowsExecutions.Request.ListQuery.Status? = nil,
        parentRunId: String? = nil
    ) async throws(Medusa.Failure) -> MedusaContracts5.Admin.WorkflowsExecutions.Reply.List {
        try await self.contract.admin.workflowsExecutions.list(
            MedusaContracts5.Admin.WorkflowsExecutions.Request.ListQuery(
                fields: fields,
                offset: offset,
                limit: limit,
                order: order,
                transactionId: transactionId,
                workflowId: workflowId,
                q: q,
                withDeleted: withDeleted,
                state: state,
                createdAt: createdAt,
                status: status,
                parentRunId: parentRunId
            )
        )
    }
}
