const std = @import("std");
const print = std.debug.print;
const ArrayList = std.ArrayList;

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
    // Создаем экземпляр структуры Point
    var point = Point{ .x = 3.5, .y = 7.2 };
    
    // Выводим информацию о точке
    point.display();
    
    // Генерируем случайное имя файла
    var prng = std.rand.DefaultPrng.init(@as(u64, @intFromPtr(&point)));
    var random = prng.random();
    var file_name_buffer: [16]u8 = undefined;
    std.fmt.bufPrint(&file_name_buffer, "point_{d}.bin", .{random.int(u32)}) catch "point_data.bin";
    
    // Открываем файл для записи
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();
    
    var file = try std.fs.cwd().createFile(std.mem.span(&file_name_buffer), .{});
    defer file.close();
    
    // Записываем данные в файл
    try file.writeAll(std.mem.asBytes(&point));
    
    print("Данные точки сохранены в файл: {s}\n", .{&file_name_buffer});
}