const std = @import("std");

pub fn main() !void {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit(); // Перевіряє витоки при виході з main
    const allocator = gpa.allocator();

    const n: usize = 5;
    const arr = try allocator.alloc(i32, n);
    defer allocator.free(arr); // Коментування цього рядка викликає паніку при виході

    var sum: i32 = 0;
    for (arr, 0..) |*item, i| {
        const idx: i32 = @intCast(i);
        item.* = idx * idx;
        sum += item.*;
    }
    std.debug.print("Sum: {d}\n", .{sum});
}