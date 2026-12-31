public import JSON
public import JSON_Macros

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminDeliveredEventSubscriber: Hashable, Sendable, JSON.Coded {
        public var status: Medusa.AdminDeliveredEventSubscriber.Status
        public var error: Medusa.AdminDeliveredEventSubscriber.Error
        public var id: String
        public var registered: Bool
        public var source: String

        public init(status: Medusa.AdminDeliveredEventSubscriber.Status, error: Medusa.AdminDeliveredEventSubscriber.Error, id: String, registered: Bool, source: String) {
            self.status = status
            self.error = error
            self.id = id
            self.registered = registered
            self.source = source
        }
    }
}

extension Medusa.AdminDeliveredEventSubscriber.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "succeeded": .succeeded
            case "failed": .failed
            case "not_run": .notRun
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .succeeded: "succeeded"
        case .failed: "failed"
        case .notRun: "not_run"
        case .other(let value): value
        }
    }
}

extension Medusa.AdminDeliveredEventSubscriber {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case succeeded
        case failed
        case notRun
        case other(String)
    }
}

extension Medusa.AdminDeliveredEventSubscriber {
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
