public import Tolerance

extension Tolerance {

    @frozen
    public enum Laws {}
}

extension Tolerance.Laws {

    @inlinable
    public static func validation(absolute: Scalar, relative: Scalar) -> Bool {
        let valid = absolute.isFinite && relative.isFinite && absolute >= 0 && relative >= 0
        do throws(Tolerance.Error) {
            let tolerance = try Tolerance(absolute: absolute, relative: relative)
            return valid && tolerance.absolute == absolute && tolerance.relative == relative
        } catch {
            return !valid && error == .invalidAllowance
        }
    }

    @inlinable
    public static func bound(_ tolerance: Tolerance, _ lhs: Scalar, _ rhs: Scalar) -> Bool {
        let difference = (lhs - rhs).magnitude
        guard lhs.isFinite, rhs.isFinite, difference.isFinite else { return true }
        let scale = max(lhs.magnitude, rhs.magnitude)
        let allowed = lhs == rhs || difference <= tolerance.absolute + tolerance.relative * scale
        return tolerance.contains(lhs, rhs) == allowed
    }

    @inlinable
    public static func exactness(_ lhs: Scalar, _ rhs: Scalar) -> Bool {
        do throws(Tolerance.Error) {
            return try Tolerance().contains(lhs, rhs) == (lhs == rhs)
        } catch {
            return false
        }
    }

    @inlinable
    public static func symmetry(_ tolerance: Tolerance, _ lhs: Scalar, _ rhs: Scalar) -> Bool {
        tolerance.contains(lhs, rhs) == tolerance.contains(rhs, lhs)
    }

    @inlinable
    public static func exceptions(_ tolerance: Tolerance, _ value: Scalar) -> Bool {
        !tolerance.contains(.nan, value)
            && !tolerance.contains(value, .nan)
            && tolerance.contains(.infinity, value) == (value == .infinity)
            && tolerance.contains(-.infinity, value) == (value == -.infinity)
    }

    @inlinable
    public static func overflow(_ tolerance: Tolerance, _ lhs: Scalar, _ rhs: Scalar) -> Bool {
        guard lhs.isFinite, rhs.isFinite, !(lhs - rhs).isFinite else { return true }
        let scale = max(lhs.magnitude, rhs.magnitude)
        let scaled = (lhs / scale - rhs / scale).magnitude
        let allowed = scaled <= tolerance.absolute / scale + tolerance.relative
        do throws(Tolerance.Error) {
            let absolute = try Tolerance(absolute: tolerance.absolute)
            return tolerance.contains(lhs, rhs) == allowed && !absolute.contains(lhs, rhs)
        } catch {
            return false
        }
    }
}
