public import HTTP
public import HTTP_Router_Interface
public import Interface

extension MedusaContracts4.Admin.Promotions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Rules: Rules.Interface, Sendable {
        public protocol Interface {
            var batch: MedusaContracts4.Admin.Promotions.Rules.Batch { get }
        }
    }
}

extension MedusaContracts4.Admin.Promotions.Rules: HTTP.Interface {}
