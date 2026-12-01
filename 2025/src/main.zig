const std = @import("std");
const _2025 = @import("_2025");

pub fn main() !void {
    // Prepare arguments
    var general_purpose_allocator: std.heap.GeneralPurposeAllocator(.{}) = .init;
    const gpa = general_purpose_allocator.allocator();
    const args = try std.process.argsAlloc(gpa);
    defer std.process.argsFree(gpa, args);

    // Parse 1st argument for day
    const dayArg = try std.fmt.parseInt(u32, args[1], 10);

    try _2025.executeDay(dayArg);
}
