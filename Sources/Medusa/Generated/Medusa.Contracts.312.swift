public import Medusa_Types

extension Medusa.Path.Admin.Workflow {
    public struct Compensation: Sendable {
        package let contract: MedusaContracts.API
        package let workflowId: String
    }
}

extension Medusa.Path.Admin.Workflow {
    public var compensation: Medusa.Path.Admin.Workflow.Compensation { .init(contract: contract, workflowId: workflowId) }
}
