const std = @import("std");

const Point = struct {
    x: f64,
    y: f64,
    label: []const u8,
};

pub fn main() !void {
    var arena = std.heap.ArenaAllocator.init(std.heap.page_allocator);
    defer arena.deinit();
    const allocator = arena.allocator();

    const rand = std.crypto.random;
    const filename = try std.fmt.allocPrint(
        allocator,
        "point_{d}.bin",
        .{rand.int(u64)},
    );

    const point = Point{
        .x = 10.5,
        .y = 20.8,
        .label = "origin",
    };

    const file = try std.fs.cwd().createFile(filename, .{});
    defer file.close();

    const options = std.json.StringifyOptions{ .whitespace = .{ .indent = .{ .spaces = 2 } } };
    const json_str = try std.json.stringify(allocator, point, options);
    try file.write(json_str);

    std.debug.print("Точка сохранена в файл: {s}\n", .{filename});
}
