import Foundation

/// A structure representing a point with x and y coordinates
struct Point {
    var x: Double
    var y: Double
    
    /// Initializes a point with the given x and y coordinates
    init(x: Double = 0.0, y: Double = 0.0) {
        self.x = x
        self.y = y
    }
    
    /// Calculates the distance from this point to another point
    func distance(to other: Point) -> Double {
        let deltaX = self.x - other.x
        let deltaY = self.y - other.y
        return sqrt(deltaX * deltaX + deltaY * deltaY)
    }
    
    /// Returns a new point with the same coordinates
    func copy() -> Point {
        return Point(x: self.x, y: self.y)
    }
}

// Example usage:
let origin = Point(x: 0.0, y: 0.0)
let pointA = Point(x: 3.0, y: 4.0)
let distance = origin.distance(to: pointA)
print("Distance from origin to pointA: \(distance)")