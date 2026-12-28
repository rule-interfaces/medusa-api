public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Medusa_Types

extension MedusaContracts5.Admin {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Search: Search.Interface, Sendable {
        public protocol Interface {
            func get(_ query: MedusaContracts5.Admin.Search.Request.GetQuery) async throws(Medusa.Failure) -> MedusaContracts5.Admin.Search.Reply.Get
        }
    }
}

extension MedusaContracts5.Admin.Search: HTTP.Interface {}

extension MedusaContracts5.Admin.Search.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/search"
        HTTP.Query.form(MedusaContracts5.Admin.Search.Request.GetQuery.self)
    }
}

extension MedusaContracts5.Admin.Search {
    public enum Request {}
}

extension MedusaContracts5.Admin.Search.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var q: String?
        public var entity: [String]?
        public var limit: Double?
        public var offset: Double?

        public init(q: String? = nil, entity: [String]? = nil, limit: Double? = nil, offset: Double? = nil) {
            self.q = q
            self.entity = entity
            self.limit = limit
            self.offset = offset
        }
    }
}

extension MedusaContracts5.Admin.Search {
    public enum Reply {}
}

extension MedusaContracts5.Admin.Search.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var results: [MedusaContracts5.Admin.Search.Reply.Get.Results]

        public init(results: [MedusaContracts5.Admin.Search.Reply.Get.Results]) {
            self.results = results
        }
    }
}

extension MedusaContracts5.Admin.Search.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Results: Hashable, Sendable, JSON.Coded {
        public var entity: String
        public var data: [JSON]
        public var count: Double
        public var offset: Double
        public var limit: Double

        public init(entity: String, data: [JSON], count: Double, offset: Double, limit: Double) {
            self.entity = entity
            self.data = data
            self.count = count
            self.offset = offset
            self.limit = limit
        }
    }
}
