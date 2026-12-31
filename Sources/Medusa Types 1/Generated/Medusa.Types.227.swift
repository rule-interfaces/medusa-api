public import JSON
public import JSON_Macros

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminFailedEventSubscriber: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var status: Medusa.AdminFailedEventSubscriber.Status
        public var registered: Bool
        public var source: String
        public var error: Medusa.AdminFailedEventSubscriber.Error

        public init(id: String, status: Medusa.AdminFailedEventSubscriber.Status, registered: Bool, source: String, error: Medusa.AdminFailedEventSubscriber.Error) {
            self.id = id
            self.status = status
            self.registered = registered
            self.source = source
            self.error = error
        }
    }
}

extension Medusa.AdminFailedEventSubscriber.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "succeeded": .succeeded
            case "failed": .failed
            case "unfinished": .unfinished
            case "not_run": .notRun
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .succeeded: "succeeded"
        case .failed: "failed"
        case .unfinished: "unfinished"
        case .notRun: "not_run"
        case .other(let value): value
        }
    }
}

extension Medusa.AdminFailedEventSubscriber {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case succeeded
        case failed
        case unfinished
        case notRun
        case other(String)
    }
}

extension Medusa.AdminFailedEventSubscriber {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Error: Hashable, Sendable, JSON.Coded {
        public var stack: String
        public var message: String

        public init(stack: String, message: String) {
            self.stack = stack
            self.message = message
        }
    }
}
