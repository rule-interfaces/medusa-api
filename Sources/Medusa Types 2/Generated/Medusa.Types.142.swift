public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Medusa_Types_1

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminStore: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var supportedCurrencies: [Medusa.AdminStoreCurrency]
        public var defaultSalesChannelId: String
        public var defaultRegionId: String
        public var defaultLocationId: String
        public var metadata: JSON
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var supportedLocales: [Medusa.AdminStoreLocale]

        public init(
            id: String,
            name: String,
            supportedCurrencies: [Medusa.AdminStoreCurrency],
            defaultSalesChannelId: String,
            defaultRegionId: String,
            defaultLocationId: String,
            metadata: JSON,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            supportedLocales: [Medusa.AdminStoreLocale]
        ) {
            self.id = id
            self.name = name
            self.supportedCurrencies = supportedCurrencies
            self.defaultSalesChannelId = defaultSalesChannelId
            self.defaultRegionId = defaultRegionId
            self.defaultLocationId = defaultLocationId
            self.metadata = metadata
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.supportedLocales = supportedLocales
        }
    }
}
