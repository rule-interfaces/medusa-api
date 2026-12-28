public import Medusa_Contracts_2
public import Medusa_Types
public import Medusa_Types_1

extension Medusa.Path.Admin.Layout {
    public struct Configuration: Sendable {
        package let contract: MedusaContracts.API
        package let zone: String
    }
}

extension Medusa.Path.Admin.Layout {
    public var configuration: Medusa.Path.Admin.Layout.Configuration { .init(contract: contract, zone: zone) }
}

extension Medusa.Path.Admin.Layout.Configuration {
    public func get() async throws(Medusa.Failure) -> Medusa.AdminLayoutConfigurationResponse { try await self.contract.admin.layouts.configuration.get(zone: self.zone) }

    public func update(
        configuration: MedusaContracts2.Admin.Layouts.Configuration.Request.Update.Configuration,
        isDefault: Bool? = nil
    ) async throws(Medusa.Failure) -> Medusa.AdminLayoutConfigurationResponse {
        try await self.contract.admin.layouts.configuration.update(zone: self.zone, MedusaContracts2.Admin.Layouts.Configuration.Request.Update(configuration: configuration, isDefault: isDefault))
    }

    public func delete() async throws(Medusa.Failure) -> MedusaContracts2.Admin.Layouts.Configuration.Reply.Delete { try await self.contract.admin.layouts.configuration.delete(zone: self.zone) }
}
