// Структура для хранения информации о точке
const Point = struct {
    x: f32,
    y: f32,
};

pub fn main() !void {
    const std = @import("std");
    const random = std.crypto.random;
    
    // Создание экземпляра точки
    const my_point = Point{
        .x = 3.5,
        .y = 7.2,
    };
    
    // Генерация случайного имени файла
    var random_name: [16]u8 = undefined;
    for (&random_name) |*c| {
        c.* = random_name_charset[random.intRangeAtMost(u8, 0, random_name_charset.len - 1)];
    }
    
    var file_name: [32]u8 = undefined;
    const name_len = try std.fmt.bufPrint(&file_name, "point_{}.txt", .{std.fmt.fmtSliceHexLower(&random_name)});
    
    // Открытие файла для записи
    const file = try std.fs.cwd().createFile(file_name[0..name_len], .{});
    defer file.close();
    
    // Запись информации о точке в файл
    try file.writeAll(try std.fmt.allocPrint(std.heap.page_allocator, "Point coordinates: x = {}, y = {}", .{my_point.x, my_point.y}));
    
    std.debug.print("Point data saved to file: {s}\n", .{file_name[0..name_len]});
}

const random_name_charset = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789";