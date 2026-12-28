public import Medusa_Types

extension Medusa.Path.Admin.Workflow {
    public struct Steps: Sendable {
        package let contract: MedusaContracts.API
        package let workflowId: String
    }
}

extension Medusa.Path.Admin.Workflow {
    public var steps: Medusa.Path.Admin.Workflow.Steps { .init(contract: contract, workflowId: workflowId) }
}
