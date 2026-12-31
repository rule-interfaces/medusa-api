import Coder_Macros
public import JSON
public import JSON_Macros

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminRegionCountry: Hashable, Sendable, JSON.Coded {
        public var id: String
        @Named("iso_2")
        public var iso2: String?
        @Named("iso_3")
        public var iso3: String?
        public var numCode: String?
        public var name: String?
        public var displayName: String?

        public init(id: String, iso2: String? = nil, iso3: String? = nil, numCode: String? = nil, name: String? = nil, displayName: String? = nil) {
            self.id = id
            self.iso2 = iso2
            self.iso3 = iso3
            self.numCode = numCode
            self.name = name
            self.displayName = displayName
        }
    }
}
