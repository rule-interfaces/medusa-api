public import Medusa_Types

extension Medusa.Path.Admin.InventoryItems {
    public struct LocationLevels: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Admin.InventoryItems {
    public var locationLevels: Medusa.Path.Admin.InventoryItems.LocationLevels { .init(contract: contract) }
}
