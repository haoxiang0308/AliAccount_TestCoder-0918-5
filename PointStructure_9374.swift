import Foundation

/// A structure representing a point with x and y coordinates
struct Point {
    var x: Double
    var y: Double
    
    /// Initializes a point with the given x and y coordinates
    init(x: Double, y: Double) {
        self.x = x
        self.y = y
    }
    
    /// Returns a string representation of the point
    var description: String {
        return "Point(x: \(x), y: \(y))"
    }
}

// Example usage:
let point = Point(x: 3.5, y: 7.2)
print(point.description)

// Additional functionality: calculating distance to another point
extension Point {
    func distance(to other: Point) -> Double {
        let dx = self.x - other.x
        let dy = self.y - other.y
        return sqrt(dx * dx + dy * dy)
    }
}

// Example of calculating distance
let point1 = Point(x: 0.0, y: 0.0)
let point2 = Point(x: 3.0, y: 4.0)
print("Distance between \(point1.description) and \(point2.description) is \(point1.distance(to: point2))")