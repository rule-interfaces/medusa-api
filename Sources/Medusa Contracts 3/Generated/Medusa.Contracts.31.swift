public import HTTP
public import HTTP_Router_Interface
public import Interface

extension MedusaContracts3.Admin.Products.Images {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Variants: Variants.Interface, Sendable {
        public protocol Interface {
            var batch: MedusaContracts3.Admin.Products.Images.Variants.Batch { get }
        }
    }
}

extension MedusaContracts3.Admin.Products.Images.Variants: HTTP.Interface {}
