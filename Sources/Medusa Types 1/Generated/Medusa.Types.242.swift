public import JSON
public import JSON_Macros

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowExecutionFn: Hashable, Sendable, JSON.Coded {
        public var state: Medusa.WorkflowExecutionFn.State
        public var status: Medusa.WorkflowExecutionFn.Status

        public init(state: Medusa.WorkflowExecutionFn.State, status: Medusa.WorkflowExecutionFn.Status) {
            self.state = state
            self.status = status
        }
    }
}

extension Medusa.WorkflowExecutionFn.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "failed": .failed
            case "not_started": .notStarted
            case "invoking": .invoking
            case "compensating": .compensating
            case "done": .done
            case "reverted": .reverted
            case "dormant": .dormant
            case "skipped": .skipped
            case "skipped_failure": .skippedFailure
            case "timeout": .timeout
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .failed: "failed"
        case .notStarted: "not_started"
        case .invoking: "invoking"
        case .compensating: "compensating"
        case .done: "done"
        case .reverted: "reverted"
        case .dormant: "dormant"
        case .skipped: "skipped"
        case .skippedFailure: "skipped_failure"
        case .timeout: "timeout"
        case .other(let value): value
        }
    }
}

extension Medusa.WorkflowExecutionFn.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "idle": .idle
            case "ok": .ok
            case "waiting_response": .waitingResponse
            case "temp_failure": .tempFailure
            case "permanent_failure": .permanentFailure
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .idle: "idle"
        case .ok: "ok"
        case .waitingResponse: "waiting_response"
        case .tempFailure: "temp_failure"
        case .permanentFailure: "permanent_failure"
        case .other(let value): value
        }
    }
}

extension Medusa.WorkflowExecutionFn {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case failed
        case notStarted
        case invoking
        case compensating
        case done
        case reverted
        case dormant
        case skipped
        case skippedFailure
        case timeout
        case other(String)
    }
}

extension Medusa.WorkflowExecutionFn {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case idle
        case ok
        case waitingResponse
        case tempFailure
        case permanentFailure
        case other(String)
    }
}
