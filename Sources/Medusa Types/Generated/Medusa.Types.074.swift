public import JSON
public import JSON_Macros
public import Medusa_Types_1

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminTaxRegionResponse: Hashable, Sendable, JSON.Coded {
        public var taxRegion: Medusa.AdminTaxRegion

        public init(taxRegion: Medusa.AdminTaxRegion) {
            self.taxRegion = taxRegion
        }
    }
}
