public import Coder
public import Email
import Medusa_Contracts_3
public import Medusa_Types
public import Medusa_Types_2

extension Medusa.Path.Admin.Order.Transfer {
    public struct Guest: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Admin.Order.Transfer {
    public var guest: Medusa.Path.Admin.Order.Transfer.Guest { .init(contract: contract, id: id) }
}

extension Medusa.Path.Admin.Order.Transfer.Guest {
    public func create(
        email: Coder::Coder.Text<Email::Email.Address>,
        version: Double? = nil,
        fields: String? = nil,
        internalNote: String? = nil,
        description: String? = nil
    ) async throws(Medusa.Failure) -> Medusa.AdminOrderResponse {
        try await self.contract.admin.orders.transfer.guest.create(
            id: self.id,
            MedusaContracts3.Admin.Orders.Transfer.Guest.Request.CreateQuery(version: version, fields: fields),
            MedusaContracts3.Admin.Orders.Transfer.Guest.Request.Create(email: email, internalNote: internalNote, description: description)
        )
    }
}
