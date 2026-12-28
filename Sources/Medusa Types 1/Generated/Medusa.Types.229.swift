public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminGeoZone: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var type: Medusa.AdminGeoZone.TypeValue
        public var countryCode: String
        public var provinceCode: String
        public var city: String
        public var postalExpression: JSON
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var deletedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(
            id: String,
            type: Medusa.AdminGeoZone.TypeValue,
            countryCode: String,
            provinceCode: String,
            city: String,
            postalExpression: JSON,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            deletedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        ) {
            self.id = id
            self.type = type
            self.countryCode = countryCode
            self.provinceCode = provinceCode
            self.city = city
            self.postalExpression = postalExpression
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.deletedAt = deletedAt
        }
    }
}

extension Medusa.AdminGeoZone.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "country": .country
            case "province": .province
            case "city": .city
            case "zip": .zip
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .country: "country"
        case .province: "province"
        case .city: "city"
        case .zip: "zip"
        case .other(let value): value
        }
    }
}

extension Medusa.AdminGeoZone {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case country
        case province
        case city
        case zip
        case other(String)
    }
}
