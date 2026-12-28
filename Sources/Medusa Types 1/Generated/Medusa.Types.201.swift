import Coder_Macros
public import JSON
public import JSON_Macros

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowExecutionContext: Hashable, Sendable, JSON.Coded {
        public var compensate: JSON
        public var errors: [Medusa.WorkflowExecutionContext.Errors]
        public var data: Medusa.WorkflowExecutionContext.Data?

        public init(compensate: JSON, errors: [Medusa.WorkflowExecutionContext.Errors], data: Medusa.WorkflowExecutionContext.Data? = nil) {
            self.compensate = compensate
            self.errors = errors
            self.data = data
        }
    }
}

extension Medusa.WorkflowExecutionContext.Data.Invoke {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Output: Hashable, Sendable, JSON.Coded {
        public var output: JSON
        @Named("compensateInput")
        public var compensateInput: JSON

        public init(output: JSON, compensateInput: JSON) {
            self.output = output
            self.compensateInput = compensateInput
        }
    }
}

extension Medusa.WorkflowExecutionContext.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Invoke: Hashable, Sendable, JSON.Coded {
        public var output: Medusa.WorkflowExecutionContext.Data.Invoke.Output?

        public init(output: Medusa.WorkflowExecutionContext.Data.Invoke.Output? = nil) {
            self.output = output
        }
    }
}

extension Medusa.WorkflowExecutionContext {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var invoke: [String: Medusa.WorkflowExecutionContext.Data.Invoke]
        public var payload: JSON?

        public init(invoke: [String: Medusa.WorkflowExecutionContext.Data.Invoke], payload: JSON? = nil) {
            self.invoke = invoke
            self.payload = payload
        }
    }
}

extension Medusa.WorkflowExecutionContext {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Errors: Hashable, Sendable, JSON.Coded {
        public var error: JSON
        public var action: String
        @Named("handlerType")
        public var handlerType: String

        public init(error: JSON, action: String, handlerType: String) {
            self.error = error
            self.action = action
            self.handlerType = handlerType
        }
    }
}
