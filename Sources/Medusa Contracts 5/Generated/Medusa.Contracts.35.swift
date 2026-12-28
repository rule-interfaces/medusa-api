public import HTTP
public import HTTP_Router_Interface
public import Interface

extension MedusaContracts5.Admin.WorkflowsExecutions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Compensation: Compensation.Interface, Sendable {
        public protocol Interface {
            var retry: MedusaContracts5.Admin.WorkflowsExecutions.Compensation.Retry { get }
        }
    }
}

extension MedusaContracts5.Admin.WorkflowsExecutions.Compensation: HTTP.Interface {}
