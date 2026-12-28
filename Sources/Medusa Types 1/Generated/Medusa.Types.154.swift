public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminCurrency: Hashable, Sendable, JSON.Coded {
        public var code: String
        public var symbol: String
        public var symbolNative: String
        public var name: String
        public var decimalDigits: Double
        public var rounding: Double
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var deletedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(
            code: String,
            symbol: String,
            symbolNative: String,
            name: String,
            decimalDigits: Double,
            rounding: Double,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            deletedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        ) {
            self.code = code
            self.symbol = symbol
            self.symbolNative = symbolNative
            self.name = name
            self.decimalDigits = decimalDigits
            self.rounding = rounding
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.deletedAt = deletedAt
        }
    }
}
