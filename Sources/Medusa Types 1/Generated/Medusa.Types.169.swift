public import JSON
public import JSON_Macros

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminModule: Hashable, Sendable, JSON.Coded {
        public var key: String

        public init(key: String) {
            self.key = key
        }
    }
}
