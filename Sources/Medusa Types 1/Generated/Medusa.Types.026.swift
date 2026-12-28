public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminQueuedEvent: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var dueAt: String
        public var id: String
        public var name: String
        public var attempts: Double
        public var maxAttempts: Double
        public var orderingKey: String
        public var state: Medusa.AdminQueuedEvent.State

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            dueAt: String,
            id: String,
            name: String,
            attempts: Double,
            maxAttempts: Double,
            orderingKey: String,
            state: Medusa.AdminQueuedEvent.State
        ) {
            self.createdAt = createdAt
            self.dueAt = dueAt
            self.id = id
            self.name = name
            self.attempts = attempts
            self.maxAttempts = maxAttempts
            self.orderingKey = orderingKey
            self.state = state
        }
    }
}

extension Medusa.AdminQueuedEvent.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ready": .ready
            case "delivering": .delivering
            case "retrying": .retrying
            case "scheduled": .scheduled
            case "blocked": .blocked
            case "held": .held
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ready: "ready"
        case .delivering: "delivering"
        case .retrying: "retrying"
        case .scheduled: "scheduled"
        case .blocked: "blocked"
        case .held: "held"
        case .other(let value): value
        }
    }
}

extension Medusa.AdminQueuedEvent {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ready
        case delivering
        case retrying
        case scheduled
        case blocked
        case held
        case other(String)
    }
}
