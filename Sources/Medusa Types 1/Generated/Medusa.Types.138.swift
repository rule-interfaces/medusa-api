public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminViewConfiguration: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var entity: String
        public var name: String
        public var userId: String
        public var isSystemDefault: Bool
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var configuration: Medusa.AdminViewConfiguration.Configuration?

        public init(
            id: String,
            entity: String,
            name: String,
            userId: String,
            isSystemDefault: Bool,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            configuration: Medusa.AdminViewConfiguration.Configuration? = nil
        ) {
            self.id = id
            self.entity = entity
            self.name = name
            self.userId = userId
            self.isSystemDefault = isSystemDefault
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.configuration = configuration
        }
    }
}

extension Medusa.AdminViewConfiguration.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Sorting: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var desc: Bool

        public init(id: String, desc: Bool) {
            self.id = id
            self.desc = desc
        }
    }
}

extension Medusa.AdminViewConfiguration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Configuration: Hashable, Sendable, JSON.Coded {
        public var visibleColumns: [String]
        public var columnOrder: [String]
        public var columnWidths: JSON?
        public var filters: JSON?
        public var sorting: Medusa.AdminViewConfiguration.Configuration.Sorting?
        public var search: String?

        public init(
            visibleColumns: [String],
            columnOrder: [String],
            columnWidths: JSON? = nil,
            filters: JSON? = nil,
            sorting: Medusa.AdminViewConfiguration.Configuration.Sorting? = nil,
            search: String? = nil
        ) {
            self.visibleColumns = visibleColumns
            self.columnOrder = columnOrder
            self.columnWidths = columnWidths
            self.filters = filters
            self.sorting = sorting
            self.search = search
        }
    }
}
