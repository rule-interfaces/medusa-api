public import JSON
import Medusa_Contracts_3
public import Medusa_Types

extension Medusa.Path.Admin {
    public struct OrderEdits: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Admin {
    public var orderEdits: Medusa.Path.Admin.OrderEdits { .init(contract: contract) }
}

extension Medusa.Path.Admin.OrderEdits {
    public func create(orderId: String, description: String? = nil, internalNote: String? = nil, metadata: JSON? = nil) async throws(Medusa.Failure) -> Medusa.AdminOrderEditResponse {
        try await self.contract.admin.orderEdits.create(
            MedusaContracts3.Admin.OrderEdits.RequestValues.Create(orderId: orderId, description: description, internalNote: internalNote, metadata: metadata)
        )
    }
}
