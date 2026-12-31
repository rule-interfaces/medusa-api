public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Medusa_Types_1

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminServiceZone: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var fulfillmentSetId: String
        public var fulfillmentSet: JSON
        public var geoZones: [Medusa.AdminGeoZone]
        public var shippingOptions: [Medusa.AdminShippingOption]
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var deletedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(
            id: String,
            name: String,
            fulfillmentSetId: String,
            fulfillmentSet: JSON,
            geoZones: [Medusa.AdminGeoZone],
            shippingOptions: [Medusa.AdminShippingOption],
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            deletedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        ) {
            self.id = id
            self.name = name
            self.fulfillmentSetId = fulfillmentSetId
            self.fulfillmentSet = fulfillmentSet
            self.geoZones = geoZones
            self.shippingOptions = shippingOptions
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.deletedAt = deletedAt
        }
    }
}
