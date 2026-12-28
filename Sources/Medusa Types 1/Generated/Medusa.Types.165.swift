public import Coder
import Form_IETF_RFC_3339
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndexInfo: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var entity: String
        public var status: Medusa.IndexInfo.Status
        public var fields: [String]
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var lastSyncedKey: String

        public init(id: String, entity: String, status: Medusa.IndexInfo.Status, fields: [String], updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, lastSyncedKey: String) {
            self.id = id
            self.entity = entity
            self.status = status
            self.fields = fields
            self.updatedAt = updatedAt
            self.lastSyncedKey = lastSyncedKey
        }
    }
}

extension Medusa.IndexInfo.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pending": .pending
            case "error": .error
            case "done": .done
            case "processing": .processing
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "pending"
        case .error: "error"
        case .done: "done"
        case .processing: "processing"
        case .other(let value): value
        }
    }
}

extension Medusa.IndexInfo {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case error
        case done
        case processing
        case other(String)
    }
}
