const std = @import("std");
const Point = struct {
    x: f32,
    y: f32,
};

pub fn main() !void {
    const point = Point{ .x = 3.5, .y = 7.2 };
    
    // Generate a random filename
    var seed: u64 = @intCast(std.time.milliTimestamp());
    var prng = std.rand.DefaultPrng.init(seed);
    var rand = prng.random();
    
    var filename_buffer: [16]u8 = undefined;
    const alphabet = "abcdefghijklmnopqrstuvwxyz0123456789";
    for (filename_buffer) |*byte| {
        byte.* = alphabet[rand.intRangeAtMost(usize, 0, alphabet.len - 1)];
    }
    
    const filename = try std.fmt.allocPrint(std.heap.page_allocator, "{s}.dat", .{filename_buffer[0..]});
    
    const file = try std.fs.cwd().createFile(filename, .{});
    defer file.close();
    
    // Serialize the point to the file
    try file.writeStruct(point);
    
    std.debug.print("Point {{x: {}, y: {}}} saved to file: {s}\n", .{ point.x, point.y, filename });
}