public import JSON
public import Medusa_Contracts_4
public import Medusa_Types_1
public import Medusa_Types_2

extension Medusa.Path.Admin {
    public struct ShippingOption: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Admin {
    public func shippingOption(_ id: String) -> Medusa.Path.Admin.ShippingOption { .init(contract: contract, id: id) }
}

extension Medusa.Path.Admin.ShippingOption {
    public func get(fields: String? = nil) async throws(Medusa.Failure) -> Medusa.AdminShippingOptionResponse {
        try await self.contract.admin.shippingOptions.get(id: self.id, MedusaContracts4.Admin.ShippingOptions.Request.GetQuery(fields: fields))
    }

    public func update(
        fields: String? = nil,
        name: String? = nil,
        data: JSON? = nil,
        priceType: MedusaContracts4.Admin.ShippingOptions.Request.Update.PriceType? = nil,
        providerId: String? = nil,
        shippingProfileId: String? = nil,
        type: Medusa.AdminCreateShippingOptionType? = nil,
        typeId: String? = nil,
        prices: [MedusaContracts4.Admin.ShippingOptions.Request.Update.Prices]? = nil,
        rules: [MedusaContracts4.Admin.ShippingOptions.Request.Update.Rules]? = nil,
        metadata: JSON? = nil
    ) async throws(Medusa.Failure) -> Medusa.AdminShippingOptionResponse {
        try await self.contract.admin.shippingOptions.update(
            id: self.id,
            MedusaContracts4.Admin.ShippingOptions.Request.UpdateQuery(fields: fields),
            MedusaContracts4.Admin.ShippingOptions.Request.Update(
                name: name,
                data: data,
                priceType: priceType,
                providerId: providerId,
                shippingProfileId: shippingProfileId,
                type: type,
                typeId: typeId,
                prices: prices,
                rules: rules,
                metadata: metadata
            )
        )
    }

    public func delete() async throws(Medusa.Failure) -> Medusa.AdminShippingOptionDeleteResponse { try await self.contract.admin.shippingOptions.delete(id: self.id) }
}
