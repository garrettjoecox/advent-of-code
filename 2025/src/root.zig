//! By convention, root.zig is the root source file when making a library.
const std = @import("std");
const day00 = @import("day00.zig");
const day01 = @import("day01.zig");
const day02 = @import("day02.zig");
const day03 = @import("day03.zig");
const day04 = @import("day04.zig");
const day05 = @import("day05.zig");
const day06 = @import("day06.zig");

pub fn executeDay(day: u32) !void {
    switch (day) {
        0 => try day00.main(),
        1 => try day01.main(),
        2 => try day02.main(),
        3 => try day03.main(),
        4 => try day04.main(),
        5 => try day05.main(),
        6 => try day06.main(),
        else => std.debug.print("Invalid day {d} provided.\n", .{day}),
    }
}
