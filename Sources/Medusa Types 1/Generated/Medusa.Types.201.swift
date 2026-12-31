import Coder_Macros
public import JSON
public import JSON_Macros

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminColumn: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var field: String
        public var sortable: Bool
        public var hideable: Bool
        public var defaultVisible: Bool
        public var dataType: Medusa.AdminColumn.DataType
        public var description: String?
        public var semanticType: String?
        public var context: String?
        public var computed: Medusa.AdminColumn.Computed?
        public var relationship: Medusa.AdminColumn.Relationship?
        public var defaultOrder: Double?
        public var category: Medusa.AdminColumn.Category?
        public var renderMode: String?
        public var filter: Medusa.AdminColumn.Filter?
        public var source: Medusa.AdminColumn.Source?
        public var customLabel: Bool?
        public var labelId: String?
        public var metadata: JSON?

        public init(
            id: String,
            name: String,
            field: String,
            sortable: Bool,
            hideable: Bool,
            defaultVisible: Bool,
            dataType: Medusa.AdminColumn.DataType,
            description: String? = nil,
            semanticType: String? = nil,
            context: String? = nil,
            computed: Medusa.AdminColumn.Computed? = nil,
            relationship: Medusa.AdminColumn.Relationship? = nil,
            defaultOrder: Double? = nil,
            category: Medusa.AdminColumn.Category? = nil,
            renderMode: String? = nil,
            filter: Medusa.AdminColumn.Filter? = nil,
            source: Medusa.AdminColumn.Source? = nil,
            customLabel: Bool? = nil,
            labelId: String? = nil,
            metadata: JSON? = nil
        ) {
            self.id = id
            self.name = name
            self.field = field
            self.sortable = sortable
            self.hideable = hideable
            self.defaultVisible = defaultVisible
            self.dataType = dataType
            self.description = description
            self.semanticType = semanticType
            self.context = context
            self.computed = computed
            self.relationship = relationship
            self.defaultOrder = defaultOrder
            self.category = category
            self.renderMode = renderMode
            self.filter = filter
            self.source = source
            self.customLabel = customLabel
            self.labelId = labelId
            self.metadata = metadata
        }
    }
}

extension Medusa.AdminColumn.DataType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "string": .string
            case "number": .number
            case "boolean": .boolean
            case "object": .object
            case "date": .date
            case "currency": .currency
            case "enum": .`enum`
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .string: "string"
        case .number: "number"
        case .boolean: "boolean"
        case .object: "object"
        case .date: "date"
        case .currency: "currency"
        case .`enum`: "enum"
        case .other(let value): value
        }
    }
}

extension Medusa.AdminColumn.Category {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "status": .status
            case "metadata": .metadata
            case "identifier": .identifier
            case "timestamp": .timestamp
            case "metric": .metric
            case "relationship": .relationship
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .status: "status"
        case .metadata: "metadata"
        case .identifier: "identifier"
        case .timestamp: "timestamp"
        case .metric: "metric"
        case .relationship: "relationship"
        case .other(let value): value
        }
    }
}

extension Medusa.AdminColumn {
    public enum DataType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case string
        case number
        case boolean
        case object
        case date
        case currency
        case `enum`
        case other(String)
    }
}

extension Medusa.AdminColumn {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Computed: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var requiredFields: [String]
        public var optionalFields: [String]

        public init(type: String, requiredFields: [String], optionalFields: [String]) {
            self.type = type
            self.requiredFields = requiredFields
            self.optionalFields = optionalFields
        }
    }
}

extension Medusa.AdminColumn {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Relationship: Hashable, Sendable, JSON.Coded {
        public var entity: String
        public var field: String

        public init(entity: String, field: String) {
            self.entity = entity
            self.field = field
        }
    }
}

extension Medusa.AdminColumn {
    public enum Category: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case status
        case metadata
        case identifier
        case timestamp
        case metric
        case relationship
        case other(String)
    }
}

extension Medusa.AdminColumn {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Filter: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var operators: [String]?
        @Named("enumValues")
        public var enumValues: [String]?
        public var relationship: Medusa.RelationshipFilterConfig?

        public init(enabled: Bool, operators: [String]? = nil, enumValues: [String]? = nil, relationship: Medusa.RelationshipFilterConfig? = nil) {
            self.enabled = enabled
            self.operators = operators
            self.enumValues = enumValues
            self.relationship = relationship
        }
    }
}

extension Medusa.AdminColumn {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Source: Hashable, Sendable, JSON.Coded {
        public var module: String
        public var entity: String

        public init(module: String, entity: String) {
            self.module = module
            self.entity = entity
        }
    }
}
