public import JSON
public import JSON_Macros
public import Medusa_Types_1

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminRegionResponse: Hashable, Sendable, JSON.Coded {
        public var region: Medusa.AdminRegion

        public init(region: Medusa.AdminRegion) {
            self.region = region
        }
    }
}
