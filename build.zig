const std = @import("std");

pub fn build(b: *std.Build) void {
    const target = b.standardTargetOptions(.{});
    const optimize = b.standardOptimizeOption(.{});

    const glym_dep = b.dependency("glym", .{
        .target = target,
        .optimize = optimize,
    });
    const glym_mod = glym_dep.module("glym");

    const shimmer_dep = b.dependency("shimmer", .{
        .target = target,
        .optimize = optimize,
    });
    const shimmer_mod = shimmer_dep.module("shimmer");

    const spark_mod = b.addModule("spark", .{
        .root_source_file = b.path("src/root.zig"),
        .target = target,
        .optimize = optimize,
    });
    spark_mod.addImport("glym", glym_mod);
    spark_mod.addImport("shimmer", shimmer_mod);

    const lib = b.addLibrary(.{
        .name = "spark",
        .linkage = .static,
        .root_module = spark_mod,
    });
    b.installArtifact(lib);

    const tests = b.addTest(.{
        .root_module = spark_mod,
    });
    const run_tests = b.addRunArtifact(tests);

    const integration_mod = b.createModule(.{
        .root_source_file = b.path("tests/integration.zig"),
        .target = target,
        .optimize = optimize,
    });
    integration_mod.addImport("glym", glym_mod);
    integration_mod.addImport("spark", spark_mod);
    const integration_tests = b.addTest(.{
        .root_module = integration_mod,
    });
    const run_integration = b.addRunArtifact(integration_tests);

    const test_step = b.step("test", "Run unit and integration tests");
    test_step.dependOn(&run_tests.step);
    test_step.dependOn(&run_integration.step);

    addExample(b, glym_mod, shimmer_mod, spark_mod, target, optimize, "input", "examples/input/main.zig");
    addExample(b, glym_mod, shimmer_mod, spark_mod, target, optimize, "textarea", "examples/textarea/main.zig");
    addExample(b, glym_mod, shimmer_mod, spark_mod, target, optimize, "progress_bar", "examples/progress_bar/main.zig");
}

fn addExample(
    b: *std.Build,
    glym_mod: *std.Build.Module,
    shimmer_mod: *std.Build.Module,
    spark_mod: *std.Build.Module,
    target: std.Build.ResolvedTarget,
    optimize: std.builtin.OptimizeMode,
    comptime name: []const u8,
    comptime root: []const u8,
) void {
    const mod = b.createModule(.{
        .root_source_file = b.path(root),
        .target = target,
        .optimize = optimize,
    });
    mod.addImport("glym", glym_mod);
    mod.addImport("shimmer", shimmer_mod);
    mod.addImport("spark", spark_mod);

    const exe = b.addExecutable(.{
        .name = name,
        .root_module = mod,
    });
    b.installArtifact(exe);

    const run = b.addRunArtifact(exe);
    const step = b.step("run-" ++ name, "Run the " ++ name ++ " example");
    step.dependOn(&run.step);
}
