public import JSON
public import JSON_Macros

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminTranslationStatisticsResponse: Hashable, Sendable, JSON.Coded {
        public var statistics: [String: Medusa.AdminTranslationStatisticsResponse.Statistics]

        public init(statistics: [String: Medusa.AdminTranslationStatisticsResponse.Statistics]) {
            self.statistics = statistics
        }
    }
}

extension Medusa.AdminTranslationStatisticsResponse.Statistics {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ByLocale: Hashable, Sendable, JSON.Coded {
        public var expected: Double
        public var translated: Double
        public var missing: Double

        public init(expected: Double, translated: Double, missing: Double) {
            self.expected = expected
            self.translated = translated
            self.missing = missing
        }
    }
}

extension Medusa.AdminTranslationStatisticsResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Statistics: Hashable, Sendable, JSON.Coded {
        public var byLocale: [String: Medusa.AdminTranslationStatisticsResponse.Statistics.ByLocale]
        public var expected: Double
        public var translated: Double
        public var missing: Double

        public init(byLocale: [String: Medusa.AdminTranslationStatisticsResponse.Statistics.ByLocale], expected: Double, translated: Double, missing: Double) {
            self.byLocale = byLocale
            self.expected = expected
            self.translated = translated
            self.missing = missing
        }
    }
}
