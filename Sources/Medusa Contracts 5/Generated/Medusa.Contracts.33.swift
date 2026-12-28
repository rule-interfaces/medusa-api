public import HTTP
public import HTTP_Router_Interface
public import Interface

extension MedusaContracts5.Admin {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Views: Views.Interface, Sendable {
        public protocol Interface {
            var entities: MedusaContracts5.Admin.Views.Entities { get }
            var columns: MedusaContracts5.Admin.Views.Columns { get }
            var configurations: MedusaContracts5.Admin.Views.Configurations { get }
        }
    }
}

extension MedusaContracts5.Admin.Views: HTTP.Interface {}
