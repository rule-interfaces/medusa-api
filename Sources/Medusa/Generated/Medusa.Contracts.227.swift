import Medusa_Contracts_3
public import Medusa_Types
public import Medusa_Types_2

extension Medusa.Path.Admin.Order {
    public struct Preview: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Admin.Order {
    public var preview: Medusa.Path.Admin.Order.Preview { .init(contract: contract, id: id) }
}

extension Medusa.Path.Admin.Order.Preview {
    public func get() async throws(Medusa.Failure) -> Medusa.AdminOrderPreviewResponse { try await self.contract.admin.orders.preview.get(id: self.id) }
}
