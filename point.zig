const std = @import("std");
const print = std.debug.print;

// Структура для хранения информации о точке
const Point = struct {
    x: f32,
    y: f32,
    
    // Метод для вывода информации о точке
    pub fn display(self: Point) void {
        print("Point(x: {}, y: {})\n", .{ self.x, self.y });
    }
};

pub fn main() !void {
    // Создаем экземпляр точки
    const point = Point{ .x = 3.5, .y = 7.2 };
    
    // Выводим информацию о точке
    point.display();
    
    // Генерируем случайное имя файла
    var prng = std.rand.DefaultPrng.init(@as(u64, @intFromPtr("random_seed")));
    const random_name = try std.fmt.allocPrint(std.heap.page_allocator, "point_data_{}.txt", .{prng.random().int(u32)});
    
    // Записываем информацию о точке в файл
    const file = try std.fs.cwd().createFile(random_name, .{});
    defer file.close();
    
    try file.writeAll(try std.fmt.allocPrint(std.heap.page_allocator, "{d},{d}", .{ point.x, point.y }));
    
    print("Data saved to file: {}\n", .{random_name});
}