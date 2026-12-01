const std = @import("std");

const exampleInput = "11-22,95-115,998-1012,1188511880-1188511890,222220-222224,1698522-1698528,446443-446449,38593856-38593862,565653-565659,824824821-824824827,2121212118-2121212124";

const puzzleInput = "96952600-96977512,6599102-6745632,32748217-32835067,561562-594935,3434310838-3434398545,150-257,864469-909426,677627997-677711085,85-120,2-19,3081-5416,34-77,35837999-36004545,598895-706186,491462157-491543875,5568703-5723454,6262530705-6262670240,8849400-8930122,385535-477512,730193-852501,577-1317,69628781-69809331,2271285646-2271342060,282-487,1716-2824,967913879-967997665,22-33,5722-11418,162057-325173,6666660033-6666677850,67640049-67720478,355185-381658,101543-146174,24562-55394,59942-93946,967864-1031782";

const Range = struct {
    start: u64 = 0,
    end: u64 = 0,
};

fn parseRanges(input: anytype) !std.ArrayList(Range) {
    var iter = std.mem.splitAny(u8, input, ",");

    var list: std.ArrayList(Range) = .empty;

    while (iter.next()) |entry| {
        var innerIter = std.mem.splitAny(u8, entry, "-");
        const startString = innerIter.next().?;
        const startNumber = try std.fmt.parseInt(u64, startString, 10);
        const endString = innerIter.next().?;
        const endNumber = try std.fmt.parseInt(u64, endString, 10);

        try list.append(std.heap.page_allocator, .{
            .start = startNumber,
            .end = endNumber,
        });
    }

    return list;
}

fn isInvalidIdForPartTwo(id: []const u8) bool {
    var divisor: usize = 1;
    while (divisor < id.len) : (divisor += 1) {
        if (@mod(id.len, divisor) == 0) {
            const pattern = id[0..divisor];
            var isRepeating = true;

            var pos: usize = divisor;
            while (pos < id.len) : (pos += divisor) {
                if (!std.mem.eql(u8, pattern, id[pos .. pos + divisor])) {
                    isRepeating = false;
                    break;
                }
            }

            if (isRepeating) {
                return true;
            }
        }
    }

    return false;
}

fn isInvalidIdForPartOne(id: []const u8) bool {
    if (id.len % 2 != 0) {
        return false;
    }

    const halfLength = id.len / 2;

    if (std.mem.eql(u8, id[0..halfLength], id[halfLength..id.len])) {
        return true;
    }

    return false;
}

fn sumOfInvalidIds(input: anytype, isInvalidId: fn ([]const u8) bool) !u64 {
    const list = try parseRanges(input);
    var invalidIds = std.AutoHashMap(u64, void).init(std.heap.page_allocator);

    // reusing chars array to avoid reallocating tons
    var chars: std.ArrayList(u8) = .empty;
    defer chars.deinit(std.heap.page_allocator);

    for (list.items) |range| {
        std.debug.print("Starting range {d} - {d}\n", .{ range.start, range.end });

        var currentId = range.start;
        while (currentId <= range.end) {
            // std.debug.print("currentId {d}\n", .{currentId});

            // Clear the chars array
            chars.clearRetainingCapacity();
            try chars.writer(std.heap.page_allocator).print("{}", .{currentId});

            if (isInvalidId(chars.items)) {
                try invalidIds.put(currentId, {});
            }

            currentId += 1;
        }
    }

    var acc: u64 = 0;
    var invalidIdsIter = invalidIds.keyIterator();
    while (invalidIdsIter.next()) |key_ptr| {
        const key = key_ptr.*;
        acc += key;
    }

    return acc;
}

pub fn main() !void {
    try std.testing.expectEqual(1227775554, sumOfInvalidIds(exampleInput, isInvalidIdForPartOne));
    try std.testing.expectEqual(28146997880, sumOfInvalidIds(puzzleInput, isInvalidIdForPartOne));
    try std.testing.expectEqual(4174379265, sumOfInvalidIds(exampleInput, isInvalidIdForPartTwo));
    try std.testing.expectEqual(40028128307, sumOfInvalidIds(puzzleInput, isInvalidIdForPartTwo));
}

test "main" {
    try main();
}
