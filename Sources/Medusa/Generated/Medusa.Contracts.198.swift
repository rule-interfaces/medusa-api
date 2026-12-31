import Medusa_Contracts_2
public import Medusa_Types
public import Medusa_Types_1

extension Medusa.Path.Admin {
    public struct FulfillmentSet: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Admin {
    public func fulfillmentSet(_ id: String) -> Medusa.Path.Admin.FulfillmentSet { .init(contract: contract, id: id) }
}

extension Medusa.Path.Admin.FulfillmentSet {
    public func delete() async throws(Medusa.Failure) -> Medusa.AdminFulfillmentSetDeleteResponse { try await self.contract.admin.fulfillmentSets.delete(id: self.id) }
}
