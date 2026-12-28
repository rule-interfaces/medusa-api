public import HTTP
public import HTTP_Router_Interface
public import Interface
import Medusa_Contracts_1
import Medusa_Contracts_2
import Medusa_Contracts_3
import Medusa_Contracts_4
import Medusa_Contracts_5
public import Medusa_Types

extension MedusaContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var admin: MedusaContracts.API.Admin { get }
            var auth: MedusaContracts.API.Auth { get }
            var store: MedusaContracts.API.Store { get }
        }
    }
}

extension MedusaContracts.API: HTTP.Interface {}

extension Medusa {
    public struct Path: Sendable {
        package let contract: MedusaContracts.API

        public init(_ api: MedusaContracts.API) { contract = api }
    }
}
