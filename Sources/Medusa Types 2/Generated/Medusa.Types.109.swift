public import JSON
public import JSON_Macros
public import Medusa_Types_1

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StoreReturnReasonResponse: Hashable, Sendable, JSON.Coded {
        public var returnReason: Medusa.StoreReturnReason

        public init(returnReason: Medusa.StoreReturnReason) {
            self.returnReason = returnReason
        }
    }
}

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StoreReturnResponse: Hashable, Sendable, JSON.Coded {
        public var `return`: Medusa.StoreReturn

        public init(return: Medusa.StoreReturn) {
            self.`return` = `return`
        }
    }
}
