public import JSON
public import JSON_Macros
public import Medusa_Types_1

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminReservationResponse: Hashable, Sendable, JSON.Coded {
        public var reservation: Medusa.AdminReservation

        public init(reservation: Medusa.AdminReservation) {
            self.reservation = reservation
        }
    }
}
