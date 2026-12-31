public import JSON
public import JSON_Macros

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminCreateTranslation: Hashable, Sendable, JSON.Coded {
        public var reference: String
        public var referenceId: String
        public var localeCode: String
        public var translations: JSON

        public init(reference: String, referenceId: String, localeCode: String, translations: JSON) {
            self.reference = reference
            self.referenceId = referenceId
            self.localeCode = localeCode
            self.translations = translations
        }
    }
}
