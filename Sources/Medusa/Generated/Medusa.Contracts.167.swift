import Medusa_Contracts_1
public import Medusa_Types
public import Medusa_Types_1

extension Medusa.Path.Admin {
    public struct Currency: Sendable {
        package let contract: MedusaContracts.API
        package let code: String
    }
}

extension Medusa.Path.Admin {
    public func currency(_ code: String) -> Medusa.Path.Admin.Currency { .init(contract: contract, code: code) }
}

extension Medusa.Path.Admin.Currency {
    public func get(fields: String? = nil) async throws(Medusa.Failure) -> Medusa.AdminCurrencyResponse {
        try await self.contract.admin.currencies.get(code: self.code, MedusaContracts1.Admin.Currencies.Request.GetQuery(fields: fields))
    }
}
