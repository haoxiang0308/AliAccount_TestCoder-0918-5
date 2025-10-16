const Point = struct {
    x: f32,
    y: f32,
};

pub fn main() void {
    const point = Point{ .x = 3.5, .y = 7.2 };
    _ = point;
}
