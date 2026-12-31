public import Medusa_Types
public import Medusa_Types_2

extension Medusa.Path.Store {
    public struct ShippingOptions: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Store {
    public var shippingOptions: Medusa.Path.Store.ShippingOptions { .init(contract: contract) }
}

extension Medusa.Path.Store.ShippingOptions {
    public func get(
        cartId: String,
        fields: String? = nil,
        offset: Double? = nil,
        limit: Double? = nil,
        order: String? = nil,
        and: [[String: String]]? = nil,
        or: [[String: String]]? = nil,
        isReturn: Bool? = nil,
        locale: String? = nil,
        xMedusaLocale: String? = nil
    ) async throws(Medusa.Failure) -> Medusa.StoreShippingOptionListResponse {
        try await self.contract.store.shippingOptions.get(
            MedusaContracts.API.Store.ShippingOptions.Request.GetQuery(
                cartId: cartId,
                fields: fields,
                offset: offset,
                limit: limit,
                order: order,
                and: and,
                or: or,
                isReturn: isReturn,
                locale: locale
            ),
            MedusaContracts.API.Store.ShippingOptions.Request.GetHeaders(xMedusaLocale: xMedusaLocale)
        )
    }
}
