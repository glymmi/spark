# spark

Prebuilt widgets for the [glym](https://github.com/glymmi/glym) TUI
runtime. Embed a `TextInput`, `TextArea`, `List` or `ProgressBar` in
your MVU app and forward key events to it.

## Status

Very early. Today spark ships four widgets extracted from glym.
More widgets (spinner, table, tabs, modal, ...) come later.

## Install

Zig 0.15.x. Add the dependency:

```sh
zig fetch --save git+https://github.com/glymmi/spark
```

Then in `build.zig`:

```zig
const spark_dep = b.dependency("spark", .{ .target = target, .optimize = optimize });
exe.root_module.addImport("spark", spark_dep.module("spark"));
```

## Example

```zig
const std = @import("std");
const glym = @import("glym");
const spark = @import("spark");

const Model = struct { input: spark.TextInput };

fn init(alloc: std.mem.Allocator) !Model {
    return .{ .input = try spark.TextInput.init(alloc) };
}
```

See `examples/` for full programs.

## License

MIT.
