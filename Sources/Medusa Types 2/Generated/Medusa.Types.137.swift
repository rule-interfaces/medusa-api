public import Coder
import Form_IETF_RFC_3339
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Medusa_Types_1

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminSearchIndex: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var entity: String
        public var provider: String
        public var status: Medusa.AdminSearchIndex.Status
        public var fields: [Medusa.AdminSearchIndexField]
        public var lastSyncedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(
            name: String,
            entity: String,
            provider: String,
            status: Medusa.AdminSearchIndex.Status,
            fields: [Medusa.AdminSearchIndexField],
            lastSyncedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        ) {
            self.name = name
            self.entity = entity
            self.provider = provider
            self.status = status
            self.fields = fields
            self.lastSyncedAt = lastSyncedAt
        }
    }
}

extension Medusa.AdminSearchIndex.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "error": .error
            case "pending": .pending
            case "building": .building
            case "ready": .ready
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .error: "error"
        case .pending: "pending"
        case .building: "building"
        case .ready: "ready"
        case .other(let value): value
        }
    }
}

extension Medusa.AdminSearchIndex {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case error
        case pending
        case building
        case ready
        case other(String)
    }
}
