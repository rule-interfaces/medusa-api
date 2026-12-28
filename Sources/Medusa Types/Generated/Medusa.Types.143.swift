import Coder_Macros
public import JSON
public import JSON_Macros
public import Medusa_Types_1

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminWorkflowExecutionExecution: Hashable, Sendable, JSON.Coded {
        public var steps: [String: Medusa.AdminWorkflowExecutionExecution.Steps]
        @Named("runId")
        public var runId: String?
        @Named("startedAt")
        public var startedAt: Double?
        @Named("timedOutAt")
        public var timedOutAt: Double?
        @Named("cancelledAt")
        public var cancelledAt: Double?

        public init(steps: [String: Medusa.AdminWorkflowExecutionExecution.Steps], runId: String? = nil, startedAt: Double? = nil, timedOutAt: Double? = nil, cancelledAt: Double? = nil) {
            self.steps = steps
            self.runId = runId
            self.startedAt = startedAt
            self.timedOutAt = timedOutAt
            self.cancelledAt = cancelledAt
        }
    }
}

extension Medusa.AdminWorkflowExecutionExecution.Steps.Status {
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
            case "skipped": .skipped
            case "retry_scheduled": .retryScheduled
            case "timed_out": .timedOut
            case "compensation_failed": .compensationFailed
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
        case .skipped: "skipped"
        case .retryScheduled: "retry_scheduled"
        case .timedOut: "timed_out"
        case .compensationFailed: "compensation_failed"
        case .other(let value): value
        }
    }
}

extension Medusa.AdminWorkflowExecutionExecution.Steps {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case succeeded
        case failed
        case pending
        case running
        case waiting
        case compensating
        case compensated
        case skipped
        case retryScheduled
        case timedOut
        case compensationFailed
        case other(String)
    }
}

extension Medusa.AdminWorkflowExecutionExecution {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Steps: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var invoke: Medusa.WorkflowExecutionFn?
        public var definition: Medusa.WorkflowExecutionDefinition?
        public var compensate: Medusa.WorkflowExecutionFn?
        public var depth: Double?
        @Named("startedAt")
        public var startedAt: Double?
        public var stepId: String?
        public var dependsOn: [String]?
        public var attempts: Double?
        public var failures: Double?
        @Named("lastAttempt")
        public var lastAttempt: Double?
        @Named("timedOutAt")
        public var timedOutAt: Double?
        public var status: Medusa.AdminWorkflowExecutionExecution.Steps.Status?
        @Named("finishedAt")
        public var finishedAt: Double?
        public var errorMessage: String?

        public init(
            id: String? = nil,
            invoke: Medusa.WorkflowExecutionFn? = nil,
            definition: Medusa.WorkflowExecutionDefinition? = nil,
            compensate: Medusa.WorkflowExecutionFn? = nil,
            depth: Double? = nil,
            startedAt: Double? = nil,
            stepId: String? = nil,
            dependsOn: [String]? = nil,
            attempts: Double? = nil,
            failures: Double? = nil,
            lastAttempt: Double? = nil,
            timedOutAt: Double? = nil,
            status: Medusa.AdminWorkflowExecutionExecution.Steps.Status? = nil,
            finishedAt: Double? = nil,
            errorMessage: String? = nil
        ) {
            self.id = id
            self.invoke = invoke
            self.definition = definition
            self.compensate = compensate
            self.depth = depth
            self.startedAt = startedAt
            self.stepId = stepId
            self.dependsOn = dependsOn
            self.attempts = attempts
            self.failures = failures
            self.lastAttempt = lastAttempt
            self.timedOutAt = timedOutAt
            self.status = status
            self.finishedAt = finishedAt
            self.errorMessage = errorMessage
        }
    }
}
