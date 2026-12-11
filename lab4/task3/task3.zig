const std = @import("std");

fn countChar(slice: []const u8, target: u8) usize {
    var count: usize = 0;
    for (slice) |ch| {
        if (ch == target) count += 1;
    }
    return count;
}

pub fn main() void {
    const text: []const u8 = "hello world";
    const sub = text[3..8]; // "lo wo", вказівник + довжина в одному типі
    std.debug.print("Count: {d}\n", .{countChar(sub, 'o')});

    // Вихід за межі у режимі Debug:
    // const bad = text[3..50]; // -> panic: index out of bounds
}