public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Medusa_Types_1

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminOrderChangeAction: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var orderChangeId: String
        public var orderChange: JSON
        public var orderId: String
        public var returnId: String
        public var claimId: String
        public var exchangeId: String
        public var order: Medusa.AdminOrder
        public var reference: Medusa.AdminOrderChangeAction.Reference
        public var referenceId: String
        public var action: Medusa.AdminOrderChangeAction.Action
        public var details: JSON
        public var internalNote: String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var ordering: Double

        @inline(never)
        public init(
            id: String,
            orderChangeId: String,
            orderChange: JSON,
            orderId: String,
            returnId: String,
            claimId: String,
            exchangeId: String,
            order: Medusa.AdminOrder,
            reference: Medusa.AdminOrderChangeAction.Reference,
            referenceId: String,
            action: Medusa.AdminOrderChangeAction.Action,
            details: JSON,
            internalNote: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            ordering: Double
        ) {
            self.id = id
            self.orderChangeId = orderChangeId
            self.orderChange = orderChange
            self.orderId = orderId
            self.returnId = returnId
            self.claimId = claimId
            self.exchangeId = exchangeId
            self.order = order
            self.reference = reference
            self.referenceId = referenceId
            self.action = action
            self.details = details
            self.internalNote = internalNote
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.ordering = ordering
        }
    }
}

extension Medusa.AdminOrderChangeAction.Reference {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "claim": .claim
            case "exchange": .exchange
            case "return": .`return`
            case "order_shipping_method": .orderShippingMethod
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .claim: "claim"
        case .exchange: "exchange"
        case .`return`: "return"
        case .orderShippingMethod: "order_shipping_method"
        case .other(let value): value
        }
    }
}

extension Medusa.AdminOrderChangeAction.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CANCEL_RETURN_ITEM": .cancelReturnItem
            case "FULFILL_ITEM": .fulfillItem
            case "DELIVER_ITEM": .deliverItem
            case "CANCEL_ITEM_FULFILLMENT": .cancelItemFulfillment
            case "ITEM_ADD": .itemAdd
            case "ITEM_REMOVE": .itemRemove
            case "ITEM_UPDATE": .itemUpdate
            case "RECEIVE_DAMAGED_RETURN_ITEM": .receiveDamagedReturnItem
            case "RECEIVE_RETURN_ITEM": .receiveReturnItem
            case "RETURN_ITEM": .returnItem
            case "SHIPPING_ADD": .shippingAdd
            case "SHIPPING_REMOVE": .shippingRemove
            case "SHIP_ITEM": .shipItem
            case "WRITE_OFF_ITEM": .writeOffItem
            case "REINSTATE_ITEM": .reinstateItem
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cancelReturnItem: "CANCEL_RETURN_ITEM"
        case .fulfillItem: "FULFILL_ITEM"
        case .deliverItem: "DELIVER_ITEM"
        case .cancelItemFulfillment: "CANCEL_ITEM_FULFILLMENT"
        case .itemAdd: "ITEM_ADD"
        case .itemRemove: "ITEM_REMOVE"
        case .itemUpdate: "ITEM_UPDATE"
        case .receiveDamagedReturnItem: "RECEIVE_DAMAGED_RETURN_ITEM"
        case .receiveReturnItem: "RECEIVE_RETURN_ITEM"
        case .returnItem: "RETURN_ITEM"
        case .shippingAdd: "SHIPPING_ADD"
        case .shippingRemove: "SHIPPING_REMOVE"
        case .shipItem: "SHIP_ITEM"
        case .writeOffItem: "WRITE_OFF_ITEM"
        case .reinstateItem: "REINSTATE_ITEM"
        case .other(let value): value
        }
    }
}

extension Medusa.AdminOrderChangeAction {
    public enum Reference: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case claim
        case exchange
        case `return`
        case orderShippingMethod
        case other(String)
    }
}

extension Medusa.AdminOrderChangeAction {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cancelReturnItem
        case fulfillItem
        case deliverItem
        case cancelItemFulfillment
        case itemAdd
        case itemRemove
        case itemUpdate
        case receiveDamagedReturnItem
        case receiveReturnItem
        case returnItem
        case shippingAdd
        case shippingRemove
        case shipItem
        case writeOffItem
        case reinstateItem
        case other(String)
    }
}
