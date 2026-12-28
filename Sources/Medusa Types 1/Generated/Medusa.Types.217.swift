public import JSON
public import JSON_Macros

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchHighlightOptions: Hashable, Sendable, JSON.Coded {
        public var fields: [String]
        public var preTag: String?
        public var postTag: String?
        public var snippet: Medusa.SearchHighlightOptions.Snippet?

        public init(fields: [String], preTag: String? = nil, postTag: String? = nil, snippet: Medusa.SearchHighlightOptions.Snippet? = nil) {
            self.fields = fields
            self.preTag = preTag
            self.postTag = postTag
            self.snippet = snippet
        }
    }
}

extension Medusa.SearchHighlightOptions.Snippet {
    public static var coder: Medusa.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Medusa.has(json, ["length"]) { return .object(try Medusa.SearchHighlightOptions.Snippet.Object.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .flag(let value): try Bool.coder.json(value)
                case .object(let value): try Medusa.SearchHighlightOptions.Snippet.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Medusa.SearchHighlightOptions.Snippet {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var length: Double

        public init(length: Double) {
            self.length = length
        }
    }
}

extension Medusa.SearchHighlightOptions {
    public enum Snippet: Hashable, Sendable, JSON.Coded {
        indirect case flag(Bool)
        indirect case object(Medusa.SearchHighlightOptions.Snippet.Object)
        case other(JSON)
    }
}
