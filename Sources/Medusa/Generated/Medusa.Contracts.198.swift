import Medusa_Contracts_2
public import Medusa_Types
public import Medusa_Types_1

extension Medusa.Path.Admin.FulfillmentProvider {
    public struct Options: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Admin.FulfillmentProvider {
    public var options: Medusa.Path.Admin.FulfillmentProvider.Options { .init(contract: contract, id: id) }
}

extension Medusa.Path.Admin.FulfillmentProvider.Options {
    public func list() async throws(Medusa.Failure) -> Medusa.AdminFulfillmentProviderOptionsListResponse { try await self.contract.admin.fulfillmentProviders.options.list(id: self.id) }
}
