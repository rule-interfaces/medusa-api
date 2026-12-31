public import JSON
public import JSON_Macros
public import Medusa_Types_1

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminProductVariantResponse: Hashable, Sendable, JSON.Coded {
        public var variant: Medusa.AdminProductVariant

        public init(variant: Medusa.AdminProductVariant) {
            self.variant = variant
        }
    }
}
