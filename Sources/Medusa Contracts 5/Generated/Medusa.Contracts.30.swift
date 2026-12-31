public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Medusa_Types

extension MedusaContracts5.Admin.WorkflowsExecutions.Steps {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Success: Success.Interface, Sendable {
        public protocol Interface {
            func create(
                workflowId: String,
                _ request: MedusaContracts5.Admin.WorkflowsExecutions.Steps.Success.Request.Create
            ) async throws(Medusa.Failure) -> MedusaContracts5.Admin.WorkflowsExecutions.Steps.Success.Reply.Create
        }
    }
}

extension MedusaContracts5.Admin.WorkflowsExecutions.Steps.Success: HTTP.Interface {}

extension MedusaContracts5.Admin.WorkflowsExecutions.Steps.Success.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/workflows-executions"
        \.workflowId
        "steps/success"
        HTTP.Body.json(MedusaContracts5.Admin.WorkflowsExecutions.Steps.Success.Request.Create.self)
    }
}

extension MedusaContracts5.Admin.WorkflowsExecutions.Steps.Success {
    public enum Request {}
}

extension MedusaContracts5.Admin.WorkflowsExecutions.Steps.Success.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var transactionId: String
        public var stepId: String
        public var response: JSON?
        public var compensateInput: JSON?
        public var action: MedusaContracts5.Admin.WorkflowsExecutions.Steps.Success.Request.Create.Action?

        public init(
            transactionId: String,
            stepId: String,
            response: JSON? = nil,
            compensateInput: JSON? = nil,
            action: MedusaContracts5.Admin.WorkflowsExecutions.Steps.Success.Request.Create.Action? = nil
        ) {
            self.transactionId = transactionId
            self.stepId = stepId
            self.response = response
            self.compensateInput = compensateInput
            self.action = action
        }
    }
}

extension MedusaContracts5.Admin.WorkflowsExecutions.Steps.Success {
    public enum Reply {}
}

extension MedusaContracts5.Admin.WorkflowsExecutions.Steps.Success.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var success: Bool

        public init(success: Bool) {
            self.success = success
        }
    }
}

extension MedusaContracts5.Admin.WorkflowsExecutions.Steps.Success.Request.Create.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "invoke": .invoke
            case "compensate": .compensate
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .invoke: "invoke"
        case .compensate: "compensate"
        case .other(let value): value
        }
    }
}

extension MedusaContracts5.Admin.WorkflowsExecutions.Steps.Success.Request.Create {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case invoke
        case compensate
        case other(String)
    }
}
