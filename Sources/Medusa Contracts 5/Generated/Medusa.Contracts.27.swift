import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Medusa_Types

extension MedusaContracts5.Admin.WorkflowsExecutions.Compensation {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Retry: Retry.Interface, Sendable {
        public protocol Interface {
            func create(
                workflowId: String,
                _ request: MedusaContracts5.Admin.WorkflowsExecutions.Compensation.Retry.Request.Create
            ) async throws(Medusa.Failure) -> MedusaContracts5.Admin.WorkflowsExecutions.Compensation.Retry.Reply.Create
        }
    }
}

extension MedusaContracts5.Admin.WorkflowsExecutions.Compensation.Retry: HTTP.Interface {}

extension MedusaContracts5.Admin.WorkflowsExecutions.Compensation.Retry.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/workflows-executions"
        \.workflowId
        "compensation/retry"
        HTTP.Body.json(MedusaContracts5.Admin.WorkflowsExecutions.Compensation.Retry.Request.Create.self)
    }
}

extension MedusaContracts5.Admin.WorkflowsExecutions.Compensation.Retry {
    public enum Request {}
}

extension MedusaContracts5.Admin.WorkflowsExecutions.Compensation.Retry.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var transactionId: String

        public init(transactionId: String) {
            self.transactionId = transactionId
        }
    }
}

extension MedusaContracts5.Admin.WorkflowsExecutions.Compensation.Retry {
    public enum Reply {}
}

extension MedusaContracts5.Admin.WorkflowsExecutions.Compensation.Retry.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var acknowledgement: MedusaContracts5.Admin.WorkflowsExecutions.Compensation.Retry.Reply.Create.Acknowledgement

        public init(acknowledgement: MedusaContracts5.Admin.WorkflowsExecutions.Compensation.Retry.Reply.Create.Acknowledgement) {
            self.acknowledgement = acknowledgement
        }
    }
}

extension MedusaContracts5.Admin.WorkflowsExecutions.Compensation.Retry.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Acknowledgement: Hashable, Sendable, JSON.Coded {
        @Named("workflowId")
        public var workflowId: String
        @Named("transactionId")
        public var transactionId: String
        @Named("hasFinished")
        public var hasFinished: Bool
        @Named("hasFailed")
        public var hasFailed: Bool
        @Named("parentStepIdempotencyKey")
        public var parentStepIdempotencyKey: String?

        public init(workflowId: String, transactionId: String, hasFinished: Bool, hasFailed: Bool, parentStepIdempotencyKey: String? = nil) {
            self.workflowId = workflowId
            self.transactionId = transactionId
            self.hasFinished = hasFinished
            self.hasFailed = hasFailed
            self.parentStepIdempotencyKey = parentStepIdempotencyKey
        }
    }
}
