const std = @import("std");
const Point = struct {
    x: f64,
    y: f64,
};

pub fn main() !void {
    const allocator = std.heap.page_allocator;
    
    // Создаём точку
    const point = Point{ .x = 3.5, .y = 7.2 };
    
    // Генерируем случайное имя файла
    var buf: [16]u8 = undefined;
    const random_name = try std.fmt.bufPrint(&buf, "point_{}.dat", .{std.time.milliTimestamp()});
    
    // Открываем файл для записи
    const file = try std.fs.cwd().createFile(random_name, .{});
    defer file.close();
    
    // Записываем данные точки в файл
    try file.writeAll(std.mem.asBytes(&point));
    
    std.debug.print("Точка сохранена в файл: {s}\n", .{random_name});
    std.debug.print("Координаты точки: x={}, y={}\n", .{ point.x, point.y });
}