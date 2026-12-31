import Medusa_Contracts_2
public import Medusa_Types
public import Medusa_Types_1

extension Medusa.Path.Admin {
    public struct Locale: Sendable {
        package let contract: MedusaContracts.API
        package let code: String
    }
}

extension Medusa.Path.Admin {
    public func locale(_ code: String) -> Medusa.Path.Admin.Locale { .init(contract: contract, code: code) }
}

extension Medusa.Path.Admin.Locale {
    public func get(fields: String? = nil) async throws(Medusa.Failure) -> Medusa.AdminLocaleResponse {
        try await self.contract.admin.locales.get(code: self.code, MedusaContracts2.Admin.Locales.Request.GetQuery(fields: fields))
    }
}
