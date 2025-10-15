const std = @import("std");
const print = std.debug.print;
const ArrayList = std.ArrayList;
const File = std.fs.File;
const ChaCha = std.crypto.random.ChaCha;

// Структура для хранения информации о точке
const Point = struct {
    x: f64,
    y: f64,
    name: []const u8 = "Point",
};

pub fn main() !void {
    // Создаем экземпляр структуры точки
    const point = Point{
        .x = 3.14,
        .y = 2.71,
        .name = "MyPoint",
    };
    
    // Генерируем случайное имя файла
    var random_bytes: [16]u8 = undefined;
    std.crypto.random.bytes(&random_bytes);
    
    var file_name_buffer: [64]u8 = undefined;
    const file_name = try std.fmt.bufPrint(&file_name_buffer, "point_data_{}.dat", .{
        std.fmt.fmtSliceHexLower(&random_bytes)
    });
    
    // Открываем файл для записи
    var file = try std.fs.cwd().createFile(file_name, .{});
    defer file.close();
    
    // Записываем данные точки в файл
    try file.writer().print("Point Name: {s}\n", .{point.name});
    try file.writer().print("X Coordinate: {d}\n", .{point.x});
    try file.writer().print("Y Coordinate: {d}\n", .{point.y});
    
    print("Point data saved to file: {s}\n", .{file_name});
}