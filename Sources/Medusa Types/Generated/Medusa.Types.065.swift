public import JSON
public import JSON_Macros
public import Medusa_Types_1

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminShippingProfileResponse: Hashable, Sendable, JSON.Coded {
        public var shippingProfile: Medusa.AdminShippingProfile

        public init(shippingProfile: Medusa.AdminShippingProfile) {
            self.shippingProfile = shippingProfile
        }
    }
}
