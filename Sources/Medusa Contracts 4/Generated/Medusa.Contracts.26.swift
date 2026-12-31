public import Coder
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Medusa_Types
public import Medusa_Types_1
public import Medusa_Types_2

extension MedusaContracts4.Admin {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SearchIndexes: SearchIndexes.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Medusa.Failure) -> Medusa.AdminSearchIndexListResponse
            func delete(id: String) async throws(Medusa.Failure) -> Medusa.AdminSearchIndexDeleteResponse
            func reindex(id: String, _ request: MedusaContracts4.Admin.SearchIndexes.Request.Reindex) async throws(Medusa.Failure) -> Medusa.AdminSearchIndexReindexResponse
        }
    }
}

extension MedusaContracts4.Admin.SearchIndexes: HTTP.Interface {}

extension MedusaContracts4.Admin.SearchIndexes.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/search-indexes"
    }
}

extension MedusaContracts4.Admin.SearchIndexes.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "admin/search-indexes"
        \.id
    }
}

extension MedusaContracts4.Admin.SearchIndexes.Reindex: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/search-indexes"
        \.id
        "reindex"
        HTTP.Body.json(MedusaContracts4.Admin.SearchIndexes.Request.Reindex.self)
    }
}

extension MedusaContracts4.Admin.SearchIndexes {
    public enum Request {}
}

extension MedusaContracts4.Admin.SearchIndexes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Reindex: Hashable, Sendable, JSON.Coded {
        public var since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var filters: JSON?
        public var strategy: MedusaContracts4.Admin.SearchIndexes.Request.Reindex.Strategy?

        public init(since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, filters: JSON? = nil, strategy: MedusaContracts4.Admin.SearchIndexes.Request.Reindex.Strategy? = nil) {
            self.since = since
            self.filters = filters
            self.strategy = strategy
        }
    }
}

extension MedusaContracts4.Admin.SearchIndexes.Request.Reindex.Strategy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "swap": .swap
            case "in_place": .inPlace
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .swap: "swap"
        case .inPlace: "in_place"
        case .other(let value): value
        }
    }
}

extension MedusaContracts4.Admin.SearchIndexes.Request.Reindex {
    public enum Strategy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case swap
        case inPlace
        case other(String)
    }
}
