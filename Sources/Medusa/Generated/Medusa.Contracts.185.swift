public import Medusa_Types

extension Medusa.Path.Admin.Exchange {
    public struct Inbound: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Admin.Exchange {
    public var inbound: Medusa.Path.Admin.Exchange.Inbound { .init(contract: contract, id: id) }
}
