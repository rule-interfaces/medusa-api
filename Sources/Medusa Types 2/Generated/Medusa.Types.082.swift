public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Medusa_Types_1

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminWorkflowExecution: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var workflowId: String
        public var transactionId: String
        public var execution: Medusa.AdminWorkflowExecutionExecution
        public var context: Medusa.WorkflowExecutionContext
        public var state: Medusa.AdminWorkflowExecution.State
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var deletedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var runId: String?
        public var status: Medusa.AdminWorkflowExecution.Status?
        public var result: JSON?
        public var finishedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var retainUntil: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var parentRunId: String?
        public var parentStepId: String?

        public init(
            id: String,
            workflowId: String,
            transactionId: String,
            execution: Medusa.AdminWorkflowExecutionExecution,
            context: Medusa.WorkflowExecutionContext,
            state: Medusa.AdminWorkflowExecution.State,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            deletedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            runId: String? = nil,
            status: Medusa.AdminWorkflowExecution.Status? = nil,
            result: JSON? = nil,
            finishedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            retainUntil: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            parentRunId: String? = nil,
            parentStepId: String? = nil
        ) {
            self.id = id
            self.workflowId = workflowId
            self.transactionId = transactionId
            self.execution = execution
            self.context = context
            self.state = state
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.deletedAt = deletedAt
            self.runId = runId
            self.status = status
            self.result = result
            self.finishedAt = finishedAt
            self.retainUntil = retainUntil
            self.parentRunId = parentRunId
            self.parentStepId = parentStepId
        }
    }
}

extension Medusa.AdminWorkflowExecution.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "not_started": .notStarted
            case "invoking": .invoking
            case "waiting_to_compensate": .waitingToCompensate
            case "compensating": .compensating
            case "done": .done
            case "reverted": .reverted
            case "failed": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .notStarted: "not_started"
        case .invoking: "invoking"
        case .waitingToCompensate: "waiting_to_compensate"
        case .compensating: "compensating"
        case .done: "done"
        case .reverted: "reverted"
        case .failed: "failed"
        case .other(let value): value
        }
    }
}

extension Medusa.AdminWorkflowExecution.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "succeeded": .succeeded
            case "failed": .failed
            case "pending": .pending
            case "running": .running
            case "waiting": .waiting
            case "compensating": .compensating
            case "compensated": .compensated
            case "cancelled": .cancelled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .succeeded: "succeeded"
        case .failed: "failed"
        case .pending: "pending"
        case .running: "running"
        case .waiting: "waiting"
        case .compensating: "compensating"
        case .compensated: "compensated"
        case .cancelled: "cancelled"
        case .other(let value): value
        }
    }
}

extension Medusa.AdminWorkflowExecution {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case notStarted
        case invoking
        case waitingToCompensate
        case compensating
        case done
        case reverted
        case failed
        case other(String)
    }
}

extension Medusa.AdminWorkflowExecution {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case succeeded
        case failed
        case pending
        case running
        case waiting
        case compensating
        case compensated
        case cancelled
        case other(String)
    }
}
