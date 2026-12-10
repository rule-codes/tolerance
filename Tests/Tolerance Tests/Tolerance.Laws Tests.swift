import Testing
import Tolerance_Test_Support

enum `Tolerance.Laws Tests` {}

extension `Tolerance.Laws Tests` {
    @Suite
    struct `Every tolerance keeps the laws of Tolerance` {}
}

extension `Tolerance.Laws Tests`.`Every tolerance keeps the laws of Tolerance` {

    static let pairs: [(Double, Double)] = [
        (1, 1), (0, -0.0), (1, 1.0.nextUp), (1, 1.5), (1, 1.5.nextUp), (100, 101), (100, 102),
        (-3, 3), (0, 1e-300), (0, .leastNonzeroMagnitude), (1, .nan), (.infinity, .infinity),
        (.infinity, -.infinity), (.infinity, .greatestFiniteMagnitude),
        (.greatestFiniteMagnitude, -.greatestFiniteMagnitude),
    ]

    static func tolerances<T: BinaryFloatingPoint>(_: T.Type) throws -> [Tolerance<T>] {
        try [
            Tolerance(),
            Tolerance(absolute: 0.5),
            Tolerance(relative: 0.01),
            Tolerance(absolute: 0.1, relative: 0.01),
            Tolerance(absolute: 1_000, relative: 1),
            Tolerance(absolute: .greatestFiniteMagnitude, relative: 0.5),
        ]
    }

    @Test
    func `An allowance that is negative, NaN or infinite is rejected when the tolerance is built`() {
        for value in [0, 1, -1, -0.0, .infinity, -.infinity, .nan] as [Double] {
            #expect(Tolerance<Double>.Laws.validation(absolute: value, relative: 0))
            #expect(Tolerance<Double>.Laws.validation(absolute: 0, relative: value))
            #expect(Tolerance<Float>.Laws.validation(absolute: Float(value), relative: 0))
            #expect(Tolerance<Float>.Laws.validation(absolute: 0, relative: Float(value)))
        }
    }

    @Test
    func `A pair is contained when equal or within the sum of both allowances`() throws {
        for tolerance in try Self.tolerances(Double.self) {
            for (lhs, rhs) in Self.pairs {
                #expect(Tolerance.Laws.bound(tolerance, lhs, rhs))
            }
        }
        for tolerance in try Self.tolerances(Float.self) {
            for (lhs, rhs) in Self.pairs {
                #expect(Tolerance.Laws.bound(tolerance, Float(lhs), Float(rhs)))
            }
        }
    }

    @Test
    func `With both allowances zero, containment is floating-point equality`() {
        for (lhs, rhs) in Self.pairs {
            #expect(Tolerance<Double>.Laws.exactness(lhs, rhs))
            #expect(Tolerance<Float>.Laws.exactness(Float(lhs), Float(rhs)))
        }
    }

    @Test
    func `Containment is symmetric`() throws {
        for tolerance in try Self.tolerances(Double.self) {
            for (lhs, rhs) in Self.pairs {
                #expect(Tolerance.Laws.symmetry(tolerance, lhs, rhs))
            }
        }
    }

    @Test
    func `NaN is never contained and an infinity matches only itself`() throws {
        for tolerance in try Self.tolerances(Double.self) {
            for value in [0, 1, -1, .greatestFiniteMagnitude, .infinity, -.infinity, .nan] as [Double] {
                #expect(Tolerance.Laws.exceptions(tolerance, value))
            }
        }
        for tolerance in try Self.tolerances(Float.self) {
            #expect(Tolerance.Laws.exceptions(tolerance, Float.greatestFiniteMagnitude))
        }
    }

    @Test
    func `A difference that overflows is compared after scaling by the larger magnitude`() throws {
        let max = Double.greatestFiniteMagnitude
        for tolerance in try Self.tolerances(Double.self) + [Tolerance(relative: 1), Tolerance(relative: 2)] {
            #expect(Tolerance.Laws.overflow(tolerance, max, -max))
            #expect(Tolerance.Laws.overflow(tolerance, -max, max / 2))
        }
        #expect(Tolerance<Float>.Laws.overflow(try Tolerance(absolute: .greatestFiniteMagnitude), .greatestFiniteMagnitude, -.greatestFiniteMagnitude))
    }
}
