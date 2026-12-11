const std = @import("std");

fn max(comptime T: type, a: T, b: T) T {
    return if (a > b) a else b;
}

pub fn main() void {
    var i: i32 = 5;
    var j: i32 = 3;
    i += 1; // У Zig немає операторів ++/--, побічні ефекти явні
    j += 1;

    const m_int = max(i32, i, j);
    const m_float = max(f64, 3.14, 2.71);

    std.debug.print("max(i32): {d}, i: {d}, j: {d}\n", .{ m_int, i, j });
    std.debug.print("max(f64): {d:.2}\n", .{m_float});
}