import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Medusa_Types
public import Medusa_Types_1
public import Medusa_Types_2

extension MedusaContracts.API.Store {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Search: Search.Interface, Sendable {
        public protocol Interface {
            func create(
                _ query: MedusaContracts.API.Store.Search.Request.CreateQuery,
                _ headers: MedusaContracts.API.Store.Search.Request.CreateHeaders,
                _ request: MedusaContracts.API.Store.Search.Request.CreateBody
            ) async throws(Medusa.Failure) -> MedusaContracts.API.Store.Search.Reply.Create
        }
    }
}

extension MedusaContracts.API.Store.Search: HTTP.Interface {}

extension MedusaContracts.API.Store.Search.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "store/search"
        HTTP.Query.form(MedusaContracts.API.Store.Search.Request.CreateQuery.self)
        HTTP.Header.record(MedusaContracts.API.Store.Search.Request.CreateHeaders.self)
        HTTP.Body.json(MedusaContracts.API.Store.Search.Request.CreateBody.self)
    }
}

extension MedusaContracts.API.Store.Search {
    public enum Request {}
}

extension MedusaContracts.API.Store.Search.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var locale: String?

        public init(locale: String? = nil) {
            self.locale = locale
        }
    }
}

extension MedusaContracts.API.Store.Search.Request {
    public struct CreateHeaders: Hashable, HTTP.Header.Record {
        public var xMedusaLocale: String?

        public init(xMedusaLocale: String? = nil) {
            self.xMedusaLocale = xMedusaLocale
        }
    }
}

extension MedusaContracts.API.Store.Search.Request {
    public enum CreateBody: Hashable, Sendable, JSON.Coded {
        indirect case queries(MedusaContracts.API.Store.Search.Request.CreateBody.Queries)
        indirect case entity(MedusaContracts.API.Store.Search.Request.CreateBody.Entity)
        case other(JSON)
    }
}

extension MedusaContracts.API.Store.Search {
    public enum Reply {}
}

extension MedusaContracts.API.Store.Search.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var results: [MedusaContracts.API.Store.Search.Reply.Create.Results]

        public init(results: [MedusaContracts.API.Store.Search.Reply.Create.Results]) {
            self.results = results
        }
    }
}

extension MedusaContracts.API.Store.Search.Request.CreateHeaders {
    public static var names: [String] { ["x-medusa-locale"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xMedusaLocale: values.xMedusaLocale)
    }

    public var values: Values { .init(xMedusaLocale: xMedusaLocale) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MedusaContracts.API.Store.Search.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-medusa-locale")
        public var xMedusaLocale: String?

        public init(xMedusaLocale: String? = nil) {
            self.xMedusaLocale = xMedusaLocale
        }
    }
}

extension MedusaContracts.API.Store.Search.Request.CreateBody.Queries.QueriesValue.Filters.Not.NotValue {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Not: Hashable, Sendable, JSON.Coded {
        @Named("$and")
        public var and: [JSON]?
        @Named("$or")
        public var or: [JSON]?
        @Named("$not")
        public var not: JSON?
        public var q: String?

        public init(and: [JSON]? = nil, or: [JSON]? = nil, not: JSON? = nil, q: String? = nil) {
            self.and = and
            self.or = or
            self.not = not
            self.q = q
        }
    }
}

extension MedusaContracts.API.Store.Search.Request.CreateBody.Queries.QueriesValue.Filters.Not {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NotValue: Hashable, Sendable, JSON.Coded {
        @Named("$and")
        public var and: [JSON]?
        @Named("$or")
        public var or: [JSON]?
        @Named("$not")
        public var not: MedusaContracts.API.Store.Search.Request.CreateBody.Queries.QueriesValue.Filters.Not.NotValue.Not?
        public var q: String?

        public init(and: [JSON]? = nil, or: [JSON]? = nil, not: MedusaContracts.API.Store.Search.Request.CreateBody.Queries.QueriesValue.Filters.Not.NotValue.Not? = nil, q: String? = nil) {
            self.and = and
            self.or = or
            self.not = not
            self.q = q
        }
    }
}

extension MedusaContracts.API.Store.Search.Request.CreateBody.Queries.QueriesValue.Filters {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Not: Hashable, Sendable, JSON.Coded {
        @Named("$and")
        public var and: [JSON]?
        @Named("$or")
        public var or: [JSON]?
        @Named("$not")
        public var not: MedusaContracts.API.Store.Search.Request.CreateBody.Queries.QueriesValue.Filters.Not.NotValue?
        public var q: String?

        public init(and: [JSON]? = nil, or: [JSON]? = nil, not: MedusaContracts.API.Store.Search.Request.CreateBody.Queries.QueriesValue.Filters.Not.NotValue? = nil, q: String? = nil) {
            self.and = and
            self.or = or
            self.not = not
            self.q = q
        }
    }
}

extension MedusaContracts.API.Store.Search.Request.CreateBody.Queries.QueriesValue {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Filters: Hashable, Sendable, JSON.Coded {
        @Named("$and")
        public var and: [JSON]?
        @Named("$or")
        public var or: [JSON]?
        @Named("$not")
        public var not: MedusaContracts.API.Store.Search.Request.CreateBody.Queries.QueriesValue.Filters.Not?
        public var q: String?

        public init(and: [JSON]? = nil, or: [JSON]? = nil, not: MedusaContracts.API.Store.Search.Request.CreateBody.Queries.QueriesValue.Filters.Not? = nil, q: String? = nil) {
            self.and = and
            self.or = or
            self.not = not
            self.q = q
        }
    }
}

extension MedusaContracts.API.Store.Search.Request.CreateBody.Queries {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueriesValue: Hashable, Sendable, JSON.Coded {
        public var entity: String
        public var fields: [String]?
        public var filters: MedusaContracts.API.Store.Search.Request.CreateBody.Queries.QueriesValue.Filters?
        public var pagination: Medusa.SearchPagination?
        public var searchOptions: Medusa.SearchOptions?

        public init(
            entity: String,
            fields: [String]? = nil,
            filters: MedusaContracts.API.Store.Search.Request.CreateBody.Queries.QueriesValue.Filters? = nil,
            pagination: Medusa.SearchPagination? = nil,
            searchOptions: Medusa.SearchOptions? = nil
        ) {
            self.entity = entity
            self.fields = fields
            self.filters = filters
            self.pagination = pagination
            self.searchOptions = searchOptions
        }
    }
}

extension MedusaContracts.API.Store.Search.Request.CreateBody.Entity.Filters.Not.NotValue.Not {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NotValue: Hashable, Sendable, JSON.Coded {
        @Named("$and")
        public var and: [JSON]?
        @Named("$or")
        public var or: [JSON]?
        @Named("$not")
        public var not: JSON?
        public var q: String?

        public init(and: [JSON]? = nil, or: [JSON]? = nil, not: JSON? = nil, q: String? = nil) {
            self.and = and
            self.or = or
            self.not = not
            self.q = q
        }
    }
}

extension MedusaContracts.API.Store.Search.Request.CreateBody.Entity.Filters.Not.NotValue {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Not: Hashable, Sendable, JSON.Coded {
        @Named("$and")
        public var and: [JSON]?
        @Named("$or")
        public var or: [JSON]?
        @Named("$not")
        public var not: MedusaContracts.API.Store.Search.Request.CreateBody.Entity.Filters.Not.NotValue.Not.NotValue?
        public var q: String?

        public init(and: [JSON]? = nil, or: [JSON]? = nil, not: MedusaContracts.API.Store.Search.Request.CreateBody.Entity.Filters.Not.NotValue.Not.NotValue? = nil, q: String? = nil) {
            self.and = and
            self.or = or
            self.not = not
            self.q = q
        }
    }
}

extension MedusaContracts.API.Store.Search.Request.CreateBody.Entity.Filters.Not {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NotValue: Hashable, Sendable, JSON.Coded {
        @Named("$and")
        public var and: [JSON]?
        @Named("$or")
        public var or: [JSON]?
        @Named("$not")
        public var not: MedusaContracts.API.Store.Search.Request.CreateBody.Entity.Filters.Not.NotValue.Not?
        public var q: String?

        public init(and: [JSON]? = nil, or: [JSON]? = nil, not: MedusaContracts.API.Store.Search.Request.CreateBody.Entity.Filters.Not.NotValue.Not? = nil, q: String? = nil) {
            self.and = and
            self.or = or
            self.not = not
            self.q = q
        }
    }
}

extension MedusaContracts.API.Store.Search.Request.CreateBody.Entity.Filters {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Not: Hashable, Sendable, JSON.Coded {
        @Named("$and")
        public var and: [JSON]?
        @Named("$or")
        public var or: [JSON]?
        @Named("$not")
        public var not: MedusaContracts.API.Store.Search.Request.CreateBody.Entity.Filters.Not.NotValue?
        public var q: String?

        public init(and: [JSON]? = nil, or: [JSON]? = nil, not: MedusaContracts.API.Store.Search.Request.CreateBody.Entity.Filters.Not.NotValue? = nil, q: String? = nil) {
            self.and = and
            self.or = or
            self.not = not
            self.q = q
        }
    }
}

extension MedusaContracts.API.Store.Search.Request.CreateBody.Entity {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Filters: Hashable, Sendable, JSON.Coded {
        @Named("$and")
        public var and: [JSON]?
        @Named("$or")
        public var or: [JSON]?
        @Named("$not")
        public var not: MedusaContracts.API.Store.Search.Request.CreateBody.Entity.Filters.Not?
        public var q: String?

        public init(and: [JSON]? = nil, or: [JSON]? = nil, not: MedusaContracts.API.Store.Search.Request.CreateBody.Entity.Filters.Not? = nil, q: String? = nil) {
            self.and = and
            self.or = or
            self.not = not
            self.q = q
        }
    }
}

extension MedusaContracts.API.Store.Search.Request.CreateBody {
    public static var coder: Medusa.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Medusa.has(json, ["queries"]) { return .queries(try MedusaContracts.API.Store.Search.Request.CreateBody.Queries.coder.parse(json: json)) }
                if json.isObject && Medusa.has(json, ["entity"]) { return .entity(try MedusaContracts.API.Store.Search.Request.CreateBody.Entity.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .queries(let value): try MedusaContracts.API.Store.Search.Request.CreateBody.Queries.coder.json(value)
                case .entity(let value): try MedusaContracts.API.Store.Search.Request.CreateBody.Entity.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension MedusaContracts.API.Store.Search.Request.CreateBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Queries: Hashable, Sendable, JSON.Coded {
        public var queries: [MedusaContracts.API.Store.Search.Request.CreateBody.Queries.QueriesValue]

        public init(queries: [MedusaContracts.API.Store.Search.Request.CreateBody.Queries.QueriesValue]) {
            self.queries = queries
        }
    }
}

extension MedusaContracts.API.Store.Search.Request.CreateBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Entity: Hashable, Sendable, JSON.Coded {
        public var entity: String
        public var fields: [String]?
        public var filters: MedusaContracts.API.Store.Search.Request.CreateBody.Entity.Filters?
        public var pagination: Medusa.SearchPagination?
        public var searchOptions: Medusa.SearchOptions?

        public init(
            entity: String,
            fields: [String]? = nil,
            filters: MedusaContracts.API.Store.Search.Request.CreateBody.Entity.Filters? = nil,
            pagination: Medusa.SearchPagination? = nil,
            searchOptions: Medusa.SearchOptions? = nil
        ) {
            self.entity = entity
            self.fields = fields
            self.filters = filters
            self.pagination = pagination
            self.searchOptions = searchOptions
        }
    }
}

extension MedusaContracts.API.Store.Search.Reply.Create.Results {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Hits: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var document: JSON
        public var score: Double?
        public var highlights: JSON?

        public init(id: String, document: JSON, score: Double? = nil, highlights: JSON? = nil) {
            self.id = id
            self.document = document
            self.score = score
            self.highlights = highlights
        }
    }
}

extension MedusaContracts.API.Store.Search.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Results: Hashable, Sendable, JSON.Coded {
        public var hits: [MedusaContracts.API.Store.Search.Reply.Create.Results.Hits]
        public var metadata: Medusa.SearchResultMetadata
        public var facets: JSON?
        public var providerMetadata: JSON?

        public init(hits: [MedusaContracts.API.Store.Search.Reply.Create.Results.Hits], metadata: Medusa.SearchResultMetadata, facets: JSON? = nil, providerMetadata: JSON? = nil) {
            self.hits = hits
            self.metadata = metadata
            self.facets = facets
            self.providerMetadata = providerMetadata
        }
    }
}
