@frozen
public struct Tolerance<Scalar: FloatingPoint> {
    public let absolute: Scalar
    public let relative: Scalar

    @inlinable
    public init(absolute: Scalar = 0, relative: Scalar = 0) throws(Error) {
        guard absolute.isFinite, relative.isFinite, absolute >= 0, relative >= 0 else {
            throw .invalidAllowance
        }
        self.absolute = absolute == 0 ? 0 : absolute
        self.relative = relative == 0 ? 0 : relative
    }
}

extension Tolerance {
    @inlinable
    public func contains(_ lhs: Scalar, _ rhs: Scalar) -> Bool {
        if lhs == rhs { return true }
        guard lhs.isFinite, rhs.isFinite else { return false }
        let difference = (lhs - rhs).magnitude
        let scale = max(lhs.magnitude, rhs.magnitude)
        guard difference.isFinite else {
            return (lhs / scale - rhs / scale).magnitude <= absolute / scale + relative
        }
        return difference <= absolute + relative * scale
    }
}

extension Tolerance: Swift::Sendable where Scalar: Swift::Sendable {}

extension Tolerance: Swift::Hashable {}
