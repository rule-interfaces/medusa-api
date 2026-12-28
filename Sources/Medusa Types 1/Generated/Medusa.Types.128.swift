public import JSON
public import JSON_Macros

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminTranslationSettingsResponse: Hashable, Sendable, JSON.Coded {
        public var translationSettings: JSON

        public init(translationSettings: JSON) {
            self.translationSettings = translationSettings
        }
    }
}
