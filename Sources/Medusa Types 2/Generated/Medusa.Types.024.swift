public import JSON
public import JSON_Macros
public import Medusa_Types_1

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminOrderEditPreviewResponse: Hashable, Sendable, JSON.Coded {
        public var orderPreview: Medusa.AdminOrderPreview

        @inline(never)
        public init(orderPreview: Medusa.AdminOrderPreview) {
            self.orderPreview = orderPreview
        }
    }
}

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminOrderEditResponse: Hashable, Sendable, JSON.Coded {
        public var orderChange: Medusa.Indirect<Medusa.AdminOrderChange>

        public init(orderChange: Medusa.Indirect<Medusa.AdminOrderChange>) {
            self.orderChange = orderChange
        }
    }
}
