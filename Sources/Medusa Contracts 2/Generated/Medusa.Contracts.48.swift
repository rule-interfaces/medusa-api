public import HTTP
public import HTTP_Router_Interface
public import Interface

extension MedusaContracts2.Admin {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Layouts: Layouts.Interface, Sendable {
        public protocol Interface {
            var configurations: MedusaContracts2.Admin.Layouts.Configurations { get }
            var configuration: MedusaContracts2.Admin.Layouts.Configuration { get }
        }
    }
}

extension MedusaContracts2.Admin.Layouts: HTTP.Interface {}
