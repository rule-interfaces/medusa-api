public import JSON
public import JSON_Macros
public import Medusa_Types_1

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminProductVariantInventoryLinkDeleteResponse: Hashable, Sendable, JSON.Coded {
        public var id: Medusa.AdminProductVariantInventoryLink
        public var object: String
        public var deleted: Bool
        public var parent: Medusa.AdminProductVariant

        @inline(never)
        public init(id: Medusa.AdminProductVariantInventoryLink, object: String, deleted: Bool, parent: Medusa.AdminProductVariant) {
            self.id = id
            self.object = object
            self.deleted = deleted
            self.parent = parent
        }
    }
}
