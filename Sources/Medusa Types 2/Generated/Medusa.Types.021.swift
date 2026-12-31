public import JSON
public import JSON_Macros
public import Medusa_Types_1

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminGiftCardResponse: Hashable, Sendable, JSON.Coded {
        public var giftCard: Medusa.Indirect<Medusa.AdminGiftCard>

        public init(giftCard: Medusa.Indirect<Medusa.AdminGiftCard>) {
            self.giftCard = giftCard
        }
    }
}

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminInventoryItemResponse: Hashable, Sendable, JSON.Coded {
        public var inventoryItem: Medusa.AdminInventoryItem

        public init(inventoryItem: Medusa.AdminInventoryItem) {
            self.inventoryItem = inventoryItem
        }
    }
}
