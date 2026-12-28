public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Medusa_Types

extension MedusaContracts2.Admin.Index {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Sync: Sync.Interface, Sendable {
        public protocol Interface {
            func create(_ request: MedusaContracts2.Admin.Index.Sync.Request.Create) async throws(Medusa.Failure) -> String
        }
    }
}

extension MedusaContracts2.Admin.Index.Sync: HTTP.Interface {}

extension MedusaContracts2.Admin.Index.Sync.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/index/sync"
        HTTP.Body.json(MedusaContracts2.Admin.Index.Sync.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Text, Medusa.Failure.Refusal> {
        .init(HTTP.Reply.Text(), or: Medusa.Failure.refusal)
    }
}

extension MedusaContracts2.Admin.Index.Sync {
    public enum Request {}
}

extension MedusaContracts2.Admin.Index.Sync.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var strategy: MedusaContracts2.Admin.Index.Sync.Request.Create.Strategy

        public init(strategy: MedusaContracts2.Admin.Index.Sync.Request.Create.Strategy) {
            self.strategy = strategy
        }
    }
}

extension MedusaContracts2.Admin.Index.Sync.Request.Create.Strategy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "full": .full
            case "reset": .reset
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .full: "full"
        case .reset: "reset"
        case .other(let value): value
        }
    }
}

extension MedusaContracts2.Admin.Index.Sync.Request.Create {
    public enum Strategy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case full
        case reset
        case other(String)
    }
}
