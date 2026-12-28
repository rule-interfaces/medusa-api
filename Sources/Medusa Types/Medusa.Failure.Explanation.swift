import Coder_Macros
public import JSON
public import JSON_Macros

extension Medusa.Failure {
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Explanation: JSON.Coded, Hashable, Sendable {
        @Named("type")
        public var kind: String?
        public var code: String?
        public var message: String?

        public init(kind: String? = nil, code: String? = nil, message: String? = nil) {
            self.kind = kind
            self.code = code
            self.message = message
        }
    }
}
