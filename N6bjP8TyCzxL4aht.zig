const std = @import("std");

pub fn build(b: *std.Build) void {
    const target = b.standardTargetOptions(.{});
    const optimize = b.standardOptimizeOption(.{});

    // Create executable from our simple program
    const exe = b.addExecutable(.{
        .name = "simple_program",
        .root_source_file = b.path("simple_program.zig"),  // Our simple Zig program
        .target = target,
        .optimize = optimize,
    });

    b.installArtifact(exe);
    
    // Create a run step for the executable
    const run_cmd = b.addRunArtifact(exe);
    run_cmd.step.dependOn(b.getInstallStep());
    
    const run_step = b.step("run", "Run the simple program");
    run_step.dependOn(&run_cmd.step);
}