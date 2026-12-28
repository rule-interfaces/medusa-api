public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminApiKey: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var token: String
        public var redacted: String
        public var title: String
        public var type: Medusa.AdminApiKey.TypeValue
        public var lastUsedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var createdBy: String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var revokedBy: String
        public var revokedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var deletedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(
            id: String,
            token: String,
            redacted: String,
            title: String,
            type: Medusa.AdminApiKey.TypeValue,
            lastUsedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            createdBy: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            revokedBy: String,
            revokedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            deletedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        ) {
            self.id = id
            self.token = token
            self.redacted = redacted
            self.title = title
            self.type = type
            self.lastUsedAt = lastUsedAt
            self.createdBy = createdBy
            self.createdAt = createdAt
            self.revokedBy = revokedBy
            self.revokedAt = revokedAt
            self.updatedAt = updatedAt
            self.deletedAt = deletedAt
        }
    }
}

extension Medusa.AdminApiKey.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "secret": .secret
            case "publishable": .publishable
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .secret: "secret"
        case .publishable: "publishable"
        case .other(let value): value
        }
    }
}

extension Medusa.AdminApiKey {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case secret
        case publishable
        case other(String)
    }
}
