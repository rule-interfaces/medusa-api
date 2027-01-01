#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Coder
    import Email
    import IETF_RFC_3339
    import JSON
    import Medusa_Types_1
    import Medusa_Types_2
    import Testing

    private enum Sample {
        struct Unread: Swift.Error {}

        static var date: Coder::Coder.Text<IETF.RFC.`3339`.DateTime> {
            .init("a") { _ throws(Unread) in throw Unread() }
        }

        static var email: Coder::Coder.Text<Email::Email.Address> {
            .init("a") { _ throws(Unread) in throw Unread() }
        }

        static var summary: Medusa.BaseOrderSummary {
            .init(
                paidTotal: 0,
                refundedTotal: 0,
                pendingDifference: 0,
                currentOrderTotal: 0,
                originalOrderTotal: 0,
                transactionTotal: 0,
                accountingTotal: 0
            )
        }

        static var back: Medusa.AdminReturn {
            .init(
                id: "a",
                orderId: "a",
                items: [],
                createdAt: date,
                canceledAt: date,
                orderVersion: 0,
                displayId: 0,
                receivedAt: "a",
                createdBy: "a",
                requestedAt: "a"
            )
        }

        static var exchange: Medusa.AdminExchange {
            .init(
                orderId: "a",
                returnItems: [],
                additionalItems: [],
                id: "a",
                createdAt: date,
                updatedAt: date,
                canceledAt: date,
                deletedAt: date
            )
        }

        static var order: Medusa.AdminOrder {
            .init(
                paymentCollections: [],
                id: "a",
                version: 0,
                regionId: "a",
                customerId: "a",
                salesChannelId: "a",
                email: email,
                currencyCode: "a",
                items: [],
                shippingMethods: [],
                paymentStatus: .canceled,
                fulfillmentStatus: .canceled,
                summary: summary,
                createdAt: date,
                updatedAt: date,
                originalItemTotal: 0,
                originalItemSubtotal: 0,
                originalItemTaxTotal: 0,
                itemTotal: 0,
                itemSubtotal: 0,
                itemTaxTotal: 0,
                originalTotal: 0,
                originalSubtotal: 0,
                originalTaxTotal: 0,
                total: 0,
                subtotal: 0,
                taxTotal: 0,
                discountTotal: 0,
                discountTaxTotal: 0,
                giftCardTotal: 0,
                giftCardTaxTotal: 0,
                shippingTotal: 0,
                shippingSubtotal: 0,
                shippingTaxTotal: 0,
                originalShippingTotal: 0,
                originalShippingSubtotal: 0,
                originalShippingTaxTotal: 0,
                status: "a",
                creditLineTotal: 0,
                itemDiscountTotal: 0,
                shippingDiscountTotal: 0
            )
        }

        static var claim: Medusa.AdminClaim {
            .init(
                id: "a",
                orderId: "a",
                claimItems: [],
                additionalItems: [],
                return: back,
                displayId: 0,
                createdAt: date,
                updatedAt: date,
                order: order,
                type: .replace,
                orderVersion: "a",
                canceledAt: date
            )
        }

        static var change: Medusa.AdminOrderChange {
            .init(
                id: "a",
                version: 0,
                orderId: "a",
                returnId: "a",
                exchangeId: "a",
                claimId: "a",
                order: order,
                returnOrder: back,
                exchange: exchange,
                claim: Medusa.Indirect(claim),
                actions: [],
                status: .canceled,
                requestedBy: "a",
                requestedAt: date,
                confirmedBy: "a",
                confirmedAt: date,
                declinedBy: "a",
                declinedReason: "a",
                metadata: .null,
                declinedAt: date,
                canceledBy: "a",
                canceledAt: date,
                createdAt: date,
                updatedAt: date,
                createdBy: "a",
                internalNote: "a"
            )
        }

        static var preview: Medusa.AdminOrderPreview {
            .init(
                returnRequestedTotal: 0,
                orderChange: Medusa.Indirect(change),
                items: [],
                currencyCode: "a",
                version: 0,
                id: "a",
                regionId: "a",
                customerId: "a",
                salesChannelId: "a",
                email: email,
                paymentCollections: [],
                paymentStatus: .canceled,
                fulfillmentStatus: .canceled,
                summary: summary,
                createdAt: date,
                updatedAt: date,
                originalItemTotal: 0,
                originalItemSubtotal: 0,
                originalItemTaxTotal: 0,
                itemTotal: 0,
                itemSubtotal: 0,
                itemTaxTotal: 0,
                originalTotal: 0,
                originalSubtotal: 0,
                originalTaxTotal: 0,
                total: 0,
                subtotal: 0,
                taxTotal: 0,
                discountTotal: 0,
                discountTaxTotal: 0,
                giftCardTotal: 0,
                giftCardTaxTotal: 0,
                shippingTotal: 0,
                shippingSubtotal: 0,
                shippingTaxTotal: 0,
                originalShippingTotal: 0,
                originalShippingSubtotal: 0,
                originalShippingTaxTotal: 0,
                status: "a",
                creditLineTotal: 0,
                itemDiscountTotal: 0,
                shippingDiscountTotal: 0
            )
        }

        static var location: Medusa.AdminStockLocation {
            .init(
                id: "a",
                name: "a",
                addressId: "a",
                metadata: .null
            )
        }

        static var fulfillment: Medusa.AdminFulfillmentSet {
            .init(
                id: "a",
                name: "a",
                type: "a",
                location: location,
                serviceZones: [],
                createdAt: date,
                updatedAt: date,
                deletedAt: date
            )
        }
    }

    extension Allocations {
        @Test
        func `Previews of a claim, and a fulfillment set`() {
            do {
                let preview = Sample.preview
                let claim = Medusa.Indirect(Sample.claim)
                Self.record("Medusa.AdminClaimPreviewResponse.init(orderPreview:claim:)", expected: 0) {
                    Benchmark.consume(Medusa.AdminClaimPreviewResponse(orderPreview: preview, claim: claim))
                }
            }
            do {
                let preview = Sample.preview
                let back = Sample.back
                Self.record("Medusa.AdminClaimReturnPreviewResponse.init(orderPreview:return:)", expected: 0) {
                    Benchmark.consume(Medusa.AdminClaimReturnPreviewResponse(orderPreview: preview, return: back))
                }
            }
            do {
                let back = Sample.back
                let preview = Sample.preview
                let claim = Medusa.Indirect(Sample.claim)
                Self.record("Medusa.AdminClaimRequestResponse.init(return:orderPreview:claim:)", expected: 0) {
                    Benchmark.consume(Medusa.AdminClaimRequestResponse(return: back, orderPreview: preview, claim: claim))
                }
            }
            do {
                let set = Sample.fulfillment
                Self.record("Medusa.AdminFulfillmentSetResponse.init(fulfillmentSet:)", expected: 0) {
                    Benchmark.consume(Medusa.AdminFulfillmentSetResponse(fulfillmentSet: set))
                }
            }
        }
    }
#endif
