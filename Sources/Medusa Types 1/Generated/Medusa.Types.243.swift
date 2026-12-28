import Coder_Macros
public import JSON
public import JSON_Macros

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowExecutionDefinition: Hashable, Sendable, JSON.Coded {
        public var async: Bool?
        @Named("compensateAsync")
        public var compensateAsync: Bool?
        @Named("noCompensation")
        public var noCompensation: Bool?
        @Named("continueOnPermanentFailure")
        public var continueOnPermanentFailure: Bool?
        @Named("skipOnPermanentFailure")
        public var skipOnPermanentFailure: Medusa.WorkflowExecutionDefinition.SkipOnPermanentFailure?
        @Named("maxRetries")
        public var maxRetries: Double?
        @Named("noWait")
        public var noWait: Bool?
        @Named("retryInterval")
        public var retryInterval: Double?
        @Named("retryIntervalAwaiting")
        public var retryIntervalAwaiting: Double?
        @Named("saveResponse")
        public var saveResponse: Bool?
        public var timeout: Double?
        @Named("autoRetry")
        public var autoRetry: Bool?
        @Named("maxAwaitingRetries")
        public var maxAwaitingRetries: Double?
        public var action: String?

        public init(
            async: Bool? = nil,
            compensateAsync: Bool? = nil,
            noCompensation: Bool? = nil,
            continueOnPermanentFailure: Bool? = nil,
            skipOnPermanentFailure: Medusa.WorkflowExecutionDefinition.SkipOnPermanentFailure? = nil,
            maxRetries: Double? = nil,
            noWait: Bool? = nil,
            retryInterval: Double? = nil,
            retryIntervalAwaiting: Double? = nil,
            saveResponse: Bool? = nil,
            timeout: Double? = nil,
            autoRetry: Bool? = nil,
            maxAwaitingRetries: Double? = nil,
            action: String? = nil
        ) {
            self.async = async
            self.compensateAsync = compensateAsync
            self.noCompensation = noCompensation
            self.continueOnPermanentFailure = continueOnPermanentFailure
            self.skipOnPermanentFailure = skipOnPermanentFailure
            self.maxRetries = maxRetries
            self.noWait = noWait
            self.retryInterval = retryInterval
            self.retryIntervalAwaiting = retryIntervalAwaiting
            self.saveResponse = saveResponse
            self.timeout = timeout
            self.autoRetry = autoRetry
            self.maxAwaitingRetries = maxAwaitingRetries
            self.action = action
        }
    }
}

extension Medusa.WorkflowExecutionDefinition.SkipOnPermanentFailure {
    public static var coder: Medusa.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Medusa.WorkflowExecutionDefinition {
    public enum SkipOnPermanentFailure: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case flag(Bool)
        case other(JSON)
    }
}
