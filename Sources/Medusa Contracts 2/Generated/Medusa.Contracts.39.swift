public import HTTP
public import HTTP_Router_Interface
public import Interface

extension MedusaContracts2.Admin {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Index: Index.Interface, Sendable {
        public protocol Interface {
            var details: MedusaContracts2.Admin.Index.Details { get }
            var sync: MedusaContracts2.Admin.Index.Sync { get }
        }
    }
}

extension MedusaContracts2.Admin.Index: HTTP.Interface {}
