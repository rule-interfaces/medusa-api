public import Medusa_Types

extension Medusa.Path.Admin {
    public struct View: Sendable {
        package let contract: MedusaContracts.API
        package let entity: String
    }
}

extension Medusa.Path.Admin {
    public func view(_ entity: String) -> Medusa.Path.Admin.View { .init(contract: contract, entity: entity) }
}
