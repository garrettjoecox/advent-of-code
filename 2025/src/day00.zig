const std = @import("std");

const exampleInput =
    \\10
    \\20
    \\30
;

const puzzleInput =
    \\10
    \\20
    \\30
    \\40
    \\50
;

fn parseNumbers(input: anytype) !std.ArrayList(i32) {
    // Create an iterator that splits the input by newlines
    var iter = std.mem.splitAny(u8, input, "\n");

    // Initialize an empty ArrayList (the . prefix on empty seems to reference the defined type, so it's the same as std.ArrayList(i32).empty)
    var list: std.ArrayList(i32) = .empty;

    while (iter.next()) |entry| {
        // Parse the number from the string slice
        if (std.fmt.parseInt(i32, entry, 10)) |number| {
            // Append the number to the list, I don't fully understand the allocation stuff but this seems to work.
            try list.append(std.heap.page_allocator, number);
        } else |err| switch (err) {
            // Just warn and skip invalid entries
            std.fmt.ParseIntError.InvalidCharacter => {
                std.debug.print("Unable to parse number {s}\n", .{entry});
                continue;
            },
            else => return err,
        }
    }

    return list;
}

fn doTheThing(input: anytype) !i32 {
    const list = try parseNumbers(input);

    var acc: i32 = 0;
    for (list.items) |number| {
        // std.debug.print("acc {d}, number {d}\n", .{ acc, number });
        acc += number;
    }

    return acc;
}

pub fn main() !void {
    try std.testing.expectEqual(60, doTheThing(exampleInput));
    try std.testing.expectEqual(150, doTheThing(puzzleInput));
}

test "main" {
    try main();
}
