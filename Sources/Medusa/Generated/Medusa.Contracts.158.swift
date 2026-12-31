public import Medusa_Types

extension Medusa.Path.Admin.Claim {
    public struct Outbound: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Admin.Claim {
    public var outbound: Medusa.Path.Admin.Claim.Outbound { .init(contract: contract, id: id) }
}
