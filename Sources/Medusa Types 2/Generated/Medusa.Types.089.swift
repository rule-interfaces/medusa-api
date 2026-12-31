public import JSON
public import JSON_Macros
public import Medusa_Types_1

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StoreCollectionResponse: Hashable, Sendable, JSON.Coded {
        public var collection: Medusa.StoreCollection

        public init(collection: Medusa.StoreCollection) {
            self.collection = collection
        }
    }
}
