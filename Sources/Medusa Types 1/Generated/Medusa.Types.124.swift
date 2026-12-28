public import JSON
public import JSON_Macros

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminUpdateTranslation: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var reference: String?
        public var referenceId: String?
        public var localeCode: String?
        public var translations: JSON?

        public init(id: String, reference: String? = nil, referenceId: String? = nil, localeCode: String? = nil, translations: JSON? = nil) {
            self.id = id
            self.reference = reference
            self.referenceId = referenceId
            self.localeCode = localeCode
            self.translations = translations
        }
    }
}
