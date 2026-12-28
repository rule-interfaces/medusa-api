public import JSON
public import JSON_Macros
public import Medusa_Types_1

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminTranslationEntitiesResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Medusa.AdminTranslationEntitiesResponse.Data]
        public var count: Double
        public var offset: Double
        public var limit: Double

        public init(data: [Medusa.AdminTranslationEntitiesResponse.Data], count: Double, offset: Double, limit: Double) {
            self.data = data
            self.count = count
            self.offset = offset
            self.limit = limit
        }
    }
}

extension Medusa.AdminTranslationEntitiesResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var translations: [Medusa.AdminTranslation]

        public init(id: String, translations: [Medusa.AdminTranslation]) {
            self.id = id
            self.translations = translations
        }
    }
}
