public import Async_Sequence
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_Reply
public import HTTP_Router_Stream
import IETF_RFC_9110
public import Interface
public import Medusa_Types
public import Medusa_Types_1

extension MedusaContracts5.Admin.WorkflowsExecutions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Subscribe: Subscribe.Interface, Sendable {
        public protocol Interface {
            func get(workflowId: String) async throws(Medusa.Failure) -> Async.Sequence.Witness<Medusa.WorkflowExecutionEvent, Medusa.Failure>
            func get(workflowId: String, transactionId: String) async throws(Medusa.Failure) -> Async.Sequence.Witness<Medusa.WorkflowExecutionEvent, Medusa.Failure>
        }
    }
}

extension MedusaContracts5.Admin.WorkflowsExecutions.Subscribe: HTTP.Interface {}

extension MedusaContracts5.Admin.WorkflowsExecutions.Subscribe.GetWorkflowId: HTTP.Streaming {
    public typealias Part = Medusa.WorkflowExecutionEvent

    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/workflows-executions"
        \.workflowId
        "subscribe"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "text/event-stream"))
    }

    public static var stream: HTTP.Reply.Stream { .init(.events) }
}

extension MedusaContracts5.Admin.WorkflowsExecutions.Subscribe.GetWorkflowIdTransactionId: HTTP.Streaming {
    public typealias Part = Medusa.WorkflowExecutionEvent

    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/workflows-executions"
        \.workflowId
        \.transactionId
        "subscribe"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "text/event-stream"))
    }

    public static var stream: HTTP.Reply.Stream { .init(.events) }
}
