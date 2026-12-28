public import HTTP
public import HTTP_Router_Interface
public import Interface

extension MedusaContracts.API.Auth {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Mfa: Mfa.Interface, Sendable {
        public protocol Interface {
            var challenges: MedusaContracts.API.Auth.Mfa.Challenges { get }
            var factors: MedusaContracts.API.Auth.Mfa.Factors { get }
            var recoveryCodes: MedusaContracts.API.Auth.Mfa.RecoveryCodes { get }
        }
    }
}

extension MedusaContracts.API.Auth.Mfa: HTTP.Interface {}
