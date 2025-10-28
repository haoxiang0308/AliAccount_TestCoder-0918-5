struct Point {
    var x: Double
    var y: Double
    
    // Optional: initializer
    init(x: Double, y: Double) {
        self.x = x
        self.y = y
    }
    
    // Optional: description method
    func description() -> String {
        return "Point(x: \(x), y: \(y))"
    }
}

// Example usage:
let point = Point(x: 3.5, y: 7.2)
print(point.description())