// Swift structure for a point with x and y coordinates
struct Point {
    var x: Double
    var y: Double
    
    // Initialize with default values
    init() {
        x = 0.0
        y = 0.0
    }
    
    // Initialize with custom values
    init(x: Double, y: Double) {
        self.x = x
        self.y = y
    }
    
    // Method to calculate distance from origin
    func distanceFromOrigin() -> Double {
        return (x * x + y * y).squareRoot()
    }
    
    // Method to calculate distance to another point
    func distanceTo(_ other: Point) -> Double {
        let dx = self.x - other.x
        let dy = self.y - other.y
        return (dx * dx + dy * dy).squareRoot()
    }
}

// Example usage:
let origin = Point()
let pointA = Point(x: 3.0, y: 4.0)

print("Point A coordinates: (\(pointA.x), \(pointA.y))")
print("Distance from origin: \(pointA.distanceFromOrigin())")

let pointB = Point(x: 7.0, y: 1.0)
let distanceAB = pointA.distanceTo(pointB)
print("Distance from A to B: \(distanceAB)")