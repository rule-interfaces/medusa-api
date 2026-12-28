public import Medusa_Contracts_2
public import Medusa_Types

extension Medusa.Path.Admin {
    public struct FeatureFlags: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Admin {
    public var featureFlags: Medusa.Path.Admin.FeatureFlags { .init(contract: contract) }
}

extension Medusa.Path.Admin.FeatureFlags {
    public func get() async throws(Medusa.Failure) -> MedusaContracts2.Admin.FeatureFlags.Reply.Get { try await self.contract.admin.featureFlags.get() }
}
