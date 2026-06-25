const std = @import("std");
const Io = std.Io;

const zig_raytracer = @import("zig_raytracer");

pub fn main(init: std.process.Init) !void {
    const io = init.io;

    const image_width: u16 = 256;
    const image_height: u16 = 256;

    var stdout_buffer: [1024]u8 = undefined;
    var stdout_writer = Io.File.stdout().writerStreaming(io, &stdout_buffer);
    const stdout = &stdout_writer.interface;

    try stdout.print("P3\n{d} {d}\n255\n", .{ image_width, image_height });
    try render(image_width, image_height, stdout);

    try stdout.flush();
}

pub fn render(image_width: u16, image_height: u16, writer: *Io.Writer) !void {
    for (0..image_width) |x| {
        for (0..image_height) |y| {
            const r: f64 = @as(f64, @floatFromInt(x)) / (image_width - 1);
            const g: f64 = @as(f64, @floatFromInt(y)) / (image_height - 1);
            const b: f64 = 0;

            const ir: u8 = @trunc(255 * r);
            const ig: u8 = @trunc(255 * g);
            const ib: u8 = @trunc(255 * b);

            // std.debug.print("X: {d} Y: {d}: R: {d}, G: {d}, B: {d}", .{ x, y, ir, ig, ib });

            try writer.print("{d} {d} {d}\n", .{ ir, ig, ib });
        }
    }
}
