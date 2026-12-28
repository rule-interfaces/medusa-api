public import JSON
public import JSON_Macros

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminProductOptionValueDeleteResponse: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var object: String
        public var deleted: Bool
        public var parent: Medusa.AdminProductOption?

        public init(id: String, object: String, deleted: Bool, parent: Medusa.AdminProductOption? = nil) {
            self.id = id
            self.object = object
            self.deleted = deleted
            self.parent = parent
        }
    }
}
