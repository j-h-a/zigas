const std = @import("std");

pub fn build(b: *std.Build) void {
    _ = b.addModule("as", .{
        .root_source_file = b.path("src/as.zig"),
    });
}
