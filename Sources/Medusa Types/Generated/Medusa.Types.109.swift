public import JSON
public import JSON_Macros
public import Medusa_Types_1

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchOptions: Hashable, Sendable, JSON.Coded {
        public var attributesToSearchOn: [String]?
        public var matchStrategy: Medusa.SearchOptions.MatchStrategy?
        public var typoTolerance: Bool?
        public var facets: [Medusa.SearchOptions.Facets]?
        public var disjunctiveFacets: Bool?
        public var highlight: Medusa.SearchOptions.Highlight?
        public var distinct: String?
        public var minScore: Double?
        public var includeScore: Bool?
        public var locales: [String]?
        public var vector: Medusa.SearchVectorOptions?
        public var count: Medusa.SearchOptions.Count?

        public init(
            attributesToSearchOn: [String]? = nil,
            matchStrategy: Medusa.SearchOptions.MatchStrategy? = nil,
            typoTolerance: Bool? = nil,
            facets: [Medusa.SearchOptions.Facets]? = nil,
            disjunctiveFacets: Bool? = nil,
            highlight: Medusa.SearchOptions.Highlight? = nil,
            distinct: String? = nil,
            minScore: Double? = nil,
            includeScore: Bool? = nil,
            locales: [String]? = nil,
            vector: Medusa.SearchVectorOptions? = nil,
            count: Medusa.SearchOptions.Count? = nil
        ) {
            self.attributesToSearchOn = attributesToSearchOn
            self.matchStrategy = matchStrategy
            self.typoTolerance = typoTolerance
            self.facets = facets
            self.disjunctiveFacets = disjunctiveFacets
            self.highlight = highlight
            self.distinct = distinct
            self.minScore = minScore
            self.includeScore = includeScore
            self.locales = locales
            self.vector = vector
            self.count = count
        }
    }
}

extension Medusa.SearchOptions.MatchStrategy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "any": .any
            case "all": .all
            case "last": .last
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .any: "any"
        case .all: "all"
        case .last: "last"
        case .other(let value): value
        }
    }
}

extension Medusa.SearchOptions.Facets.Value.Sort {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "count": .count
            case "alpha": .alpha
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .count: "count"
        case .alpha: "alpha"
        case .other(let value): value
        }
    }
}

extension Medusa.SearchOptions.Facets.Value {
    public enum Sort: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case count
        case alpha
        case other(String)
    }
}

extension Medusa.SearchOptions.Facets.Ranges.RangesValue.From {
    public static var coder: Medusa.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Medusa.SearchOptions.Facets.Ranges.RangesValue.To {
    public static var coder: Medusa.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Medusa.SearchOptions.Facets.Ranges.RangesValue {
    public enum From: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        case other(JSON)
    }
}

extension Medusa.SearchOptions.Facets.Ranges.RangesValue {
    public enum To: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        case other(JSON)
    }
}

extension Medusa.SearchOptions.Facets.Ranges {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RangesValue: Hashable, Sendable, JSON.Coded {
        public var key: String?
        public var from: Medusa.SearchOptions.Facets.Ranges.RangesValue.From?
        public var to: Medusa.SearchOptions.Facets.Ranges.RangesValue.To?

        public init(key: String? = nil, from: Medusa.SearchOptions.Facets.Ranges.RangesValue.From? = nil, to: Medusa.SearchOptions.Facets.Ranges.RangesValue.To? = nil) {
            self.key = key
            self.from = from
            self.to = to
        }
    }
}

extension Medusa.SearchOptions.Facets {
    public static var coder: Medusa.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Medusa.has(json, ["field", "type"]) {
                    do throws(JSON.Error) {
                        return .ranges(try Medusa.SearchOptions.Facets.Ranges.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Medusa.has(json, ["field", "type"]) { return .object(try Medusa.SearchOptions.Facets.Object.coder.parse(json: json)) }
                if json.isObject && Medusa.has(json, ["field"]) { return .value(try Medusa.SearchOptions.Facets.Value.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .value(let value): try Medusa.SearchOptions.Facets.Value.coder.json(value)
                case .ranges(let value): try Medusa.SearchOptions.Facets.Ranges.coder.json(value)
                case .object(let value): try Medusa.SearchOptions.Facets.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Medusa.SearchOptions.Facets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Value: Hashable, Sendable, JSON.Coded {
        public var field: String
        public var type: String?
        public var limit: Double?
        public var sort: Medusa.SearchOptions.Facets.Value.Sort?
        public var query: String?

        public init(field: String, type: String? = nil, limit: Double? = nil, sort: Medusa.SearchOptions.Facets.Value.Sort? = nil, query: String? = nil) {
            self.field = field
            self.type = type
            self.limit = limit
            self.sort = sort
            self.query = query
        }
    }
}

extension Medusa.SearchOptions.Facets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Ranges: Hashable, Sendable, JSON.Coded {
        public var field: String
        public var type: String
        public var ranges: [Medusa.SearchOptions.Facets.Ranges.RangesValue]?

        public init(field: String, type: String, ranges: [Medusa.SearchOptions.Facets.Ranges.RangesValue]? = nil) {
            self.field = field
            self.type = type
            self.ranges = ranges
        }
    }
}

extension Medusa.SearchOptions.Facets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var field: String
        public var type: String

        public init(field: String, type: String) {
            self.field = field
            self.type = type
        }
    }
}

extension Medusa.SearchOptions.Highlight {
    public static var coder: Medusa.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Medusa.has(json, ["fields"]) { return .searchHighlightOptions(try Medusa.SearchHighlightOptions.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .flag(let value): try Bool.coder.json(value)
                case .searchHighlightOptions(let value): try Medusa.SearchHighlightOptions.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Medusa.SearchOptions.Count {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "estimated": .estimated
            case "exact": .exact
            case "none": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .estimated: "estimated"
        case .exact: "exact"
        case .none: "none"
        case .other(let value): value
        }
    }
}

extension Medusa.SearchOptions {
    public enum MatchStrategy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case any
        case all
        case last
        case other(String)
    }
}

extension Medusa.SearchOptions {
    public enum Facets: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case value(Medusa.SearchOptions.Facets.Value)
        indirect case ranges(Medusa.SearchOptions.Facets.Ranges)
        indirect case object(Medusa.SearchOptions.Facets.Object)
        case other(JSON)
    }
}

extension Medusa.SearchOptions {
    public enum Highlight: Hashable, Sendable, JSON.Coded {
        indirect case flag(Bool)
        indirect case searchHighlightOptions(Medusa.SearchHighlightOptions)
        case other(JSON)
    }
}

extension Medusa.SearchOptions {
    public enum Count: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case estimated
        case exact
        case none
        case other(String)
    }
}
