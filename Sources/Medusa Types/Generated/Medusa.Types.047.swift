public import JSON
public import JSON_Macros
public import Medusa_Types_1

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminProductVariantDeleteResponse: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var object: String
        public var deleted: Bool
        public var parent: Medusa.AdminProduct?

        @inline(never)
        public init(id: String, object: String, deleted: Bool, parent: Medusa.AdminProduct? = nil) {
            self.id = id
            self.object = object
            self.deleted = deleted
            self.parent = parent
        }
    }
}
