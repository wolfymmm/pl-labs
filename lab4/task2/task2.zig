const std = @import("std");

const MathError = error{
    DivisionByZero,
    Overflow,
};

fn safeDiv(a: i32, b: i32) MathError!i32 {
    if (b == 0) return MathError.DivisionByZero;
    if (a == std.math.minInt(i32) and b == -1) return MathError.Overflow;
    return @divTrunc(a, b);
}

pub fn main() !void {
    // 1. Обробка через catch зі значенням за замовчуванням:
    const res1 = safeDiv(10, 0) catch |err| blk: {
        std.debug.print("Caught error: {}\n", .{err});
        break :blk 0;
    };
    std.debug.print("Res1: {d}\n", .{res1});

    // 2. Прокидання помилки вище через try:
    const res2 = try safeDiv(20, 4);
    std.debug.print("Res2: {d}\n", .{res2});
}