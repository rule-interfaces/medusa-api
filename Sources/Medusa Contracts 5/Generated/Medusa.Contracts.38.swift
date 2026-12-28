public import HTTP
public import HTTP_Router_Interface
public import Interface

extension MedusaContracts5.Admin.WorkflowsExecutions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Steps: Steps.Interface, Sendable {
        public protocol Interface {
            var failure: MedusaContracts5.Admin.WorkflowsExecutions.Steps.Failure { get }
            var success: MedusaContracts5.Admin.WorkflowsExecutions.Steps.Success { get }
        }
    }
}

extension MedusaContracts5.Admin.WorkflowsExecutions.Steps: HTTP.Interface {}
