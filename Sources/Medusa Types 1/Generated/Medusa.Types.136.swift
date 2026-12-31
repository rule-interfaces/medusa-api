public import JSON
public import JSON_Macros

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminEntityListResponse: Hashable, Sendable, JSON.Coded {
        public var entities: [Medusa.AdminEntityInfo]

        public init(entities: [Medusa.AdminEntityInfo]) {
            self.entities = entities
        }
    }
}
