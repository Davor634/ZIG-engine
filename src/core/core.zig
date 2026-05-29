// Core will be responsible for the engine's allocator; this means it is responsible for CREATING it, STORING it, PROVIDING ACCESS to it and DESTROYING it

const std = @import("std");

const Core = struct {
    gpa: std.heap.GeneralPurposeAllocator(.{}),

    pub fn init() Core {
        return Core{
            .gpa = std.heap.GeneralPurposeAllocator(.{}){},
        };
    }

    pub fn allocator(self: *Core) std.mem.Allocator {
        return self.gpa.allocator();
    }

    pub fn deinit(self: *Core) void {
        _ = self.gpa.deinit();
    }
};

pub fn main() !void {
    var core = Core.init();
    defer core.deinit();

    const allocator = core.allocator();

    const memory = try allocator.alloc(u8, 100);
    defer allocator.free(memory);

    std.debug.print("Allocated {} bytes\n", .{memory.len});
}
