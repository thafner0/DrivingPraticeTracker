import Foundation

/// In-memory sample records for previews and future SwiftUI views.
enum SampleData {
    private struct Records {
        let learners: [Learner]
        let cars: [Car]
        let supervisors: [Supervisor]
        let sessions: [Session]
    }

    private static let records: Records = {
        let learners = [
            Learner(
                name: "Jordan Lee",
                drivingLicenseOrPermitNumber: "SAMPLE-L-001",
                goal: Goal(components: [
                    Goal.Component(conditions: [.day, .night], duration: .seconds(50 * 3600)),
                    Goal.Component(conditions: [.night], duration: .seconds(10 * 3600))
                ])
            ),
            Learner(
                name: "Casey Morgan",
                drivingLicenseOrPermitNumber: "SAMPLE-L-002",
                goal: Goal(
                    minimumTimePeriodLength: DateComponents(month: 9),
                    components: [
                        Goal.Component(
                            conditions: [.day, .night],
                            duration: .seconds(75 * 3600),
                            distance: Measurement(value: 1_500, unit: UnitLength.miles)
                        ),
                        Goal.Component(conditions: [.night], duration: .seconds(25 * 3600))
                    ]
                )
            ),
            Learner(
                name: "Riley Chen",
                drivingLicenseOrPermitNumber: "SAMPLE-L-003",
                supervisorRequired: false,
                goal: nil
            )
        ]

        let cars = [
            Car(
                name: "Family Sedan",
                make: "Honda",
                model: "Civic",
                year: 2022,
                trimLevel: "EX",
                odometerUnits: .miles,
                registrationNumber: "SAMPLE-C-001",
                maximumPassengerCapacity: 5,
                transmissionType: .automatic
            ),
            Car(
                name: "Practice SUV",
                make: "Toyota",
                model: "RAV4",
                year: 2021,
                trimLevel: "LE",
                odometerUnits: .miles,
                registrationNumber: "SAMPLE-C-002",
                maximumPassengerCapacity: 5,
                transmissionType: .manual(clutchPedal: true)
            )
        ]

        let supervisors = [
            Supervisor(name: "Taylor Lee", drivingLicenseNumber: "SAMPLE-S-001"),
            Supervisor(name: "Morgan Chen", drivingLicenseNumber: "SAMPLE-S-002")
        ]

        let sessions = [
            Session(
                start: date(year: 2026, month: 10, day: 3, hour: 9),
                end: date(year: 2026, month: 10, day: 3, hour: 10),
                rawDrivenDistance: Measurement(value: 18, unit: UnitLength.miles),
                daylightCondition: .day,
                weatherConditions: "Clear",
                notes: "Practiced turns and smooth stops.",
                timestamp: date(year: 2026, month: 10, day: 3, hour: 10),
                timeRecordingMethod: .manual,
                car: cars[0],
                learner: learners[0]
            ),
            Session(
                start: date(year: 2026, month: 10, day: 8, hour: 19),
                end: date(year: 2026, month: 10, day: 8, hour: 20),
                rawDrivenDistance: Measurement(value: 12, unit: UnitLength.miles),
                daylightCondition: .night,
                weatherConditions: "Light rain",
                notes: "Practiced night driving and following distance.",
                timestamp: date(year: 2026, month: 10, day: 8, hour: 20),
                timeRecordingMethod: .semiAutomatic,
                car: cars[0],
                learner: learners[0]
            ),
            Session(
                start: date(year: 2026, month: 10, day: 12, hour: 14),
                end: date(year: 2026, month: 10, day: 12, hour: 15),
                rawDrivenDistance: Measurement(value: 22, unit: UnitLength.miles),
                daylightCondition: .day,
                weatherConditions: "Cloudy",
                notes: "Practiced lane changes on quieter roads.",
                timestamp: date(year: 2026, month: 10, day: 12, hour: 15),
                timeRecordingMethod: .automatic,
                car: cars[1],
                learner: learners[1]
            ),
            Session(
                start: date(year: 2026, month: 10, day: 15, hour: 18),
                end: date(year: 2026, month: 10, day: 15, hour: 19),
                rawDrivenDistance: Measurement(value: 15, unit: UnitLength.miles),
                daylightCondition: .night,
                weatherConditions: "Clear",
                notes: "Practiced parking and neighborhood routes.",
                timestamp: date(year: 2026, month: 10, day: 15, hour: 19),
                timeRecordingMethod: .manual,
                car: cars[1],
                learner: learners[1]
            ),
            Session(
                start: date(year: 2026, month: 10, day: 18, hour: 11),
                end: date(year: 2026, month: 10, day: 18, hour: 12),
                rawDrivenDistance: Measurement(value: 16, unit: UnitLength.miles),
                daylightCondition: .day,
                weatherConditions: "Sunny",
                notes: "Independent practice drive.",
                timestamp: date(year: 2026, month: 10, day: 18, hour: 12),
                timeRecordingMethod: .semiAutomatic,
                car: cars[0],
                learner: learners[2]
            )
        ]

        for session in sessions {
            let supervisorIndex = session.learner === learners[1] ? 1 : 0
            session.supervisor = supervisors[supervisorIndex]
        }

        for learner in learners {
            learner.sessions = sessions.filter { $0.learner === learner }
        }

        for car in cars {
            car.sessions = sessions.filter { $0.car === car }
        }

        for supervisor in supervisors {
            supervisor.sessionsSupervised = sessions.filter { $0.supervisor === supervisor }
        }

        return Records(
            learners: learners,
            cars: cars,
            supervisors: supervisors,
            sessions: sessions
        )
    }()

    static var learners: [Learner] { records.learners }
    static var cars: [Car] { records.cars }
    static var supervisors: [Supervisor] { records.supervisors }
    static var sessions: [Session] { records.sessions }

    private static func date(year: Int, month: Int, day: Int, hour: Int) -> Date {
        Calendar(identifier: .gregorian).date(
            from: DateComponents(
                timeZone: TimeZone(secondsFromGMT: 0),
                year: year,
                month: month,
                day: day,
                hour: hour
            )
        ) ?? .distantPast
    }
}
