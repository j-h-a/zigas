# zigas

Explicit casting is good, but so is being able to read and understand your own code.
Zig's casting syntax is egregious and unnecessary; explicit casting can still be readable.

## Before

```zig
const y: i32 = @as(i32, @intCast(height)) - @as(i32, @intFromFloat(scale * @as(f32, @floatFromInt(offset))));
```

## After

```zig
const as = @import("as");
const y = as._i32(height) - as._i32(scale * as._f32(offset));
```

All the benefit of mandatory and explicit casting, but more readable.
It would be nicer without the `as._` - but that would require a language change.

## Usage

Add to `build.zig.zon`:
```zig
.zigas = .{
    .url = "git+https://github.com/j-h-a/zigas#main",
    .hash = "...",
},
```

Add to your module in `build.zig`:
```zig
const zigas_dep = b.dependency("zigas", .{});
my_module.addImport("as", zigas_dep.module("as"));
```

## Available conversions

`_f32`, `_f64`, `_i8`, `_i16`, `_i32`, `_i64`, `_u8`, `_u16`, `_u32`, `_u64`, `_usize`, `_isize`, `_c_int`, `_c_uint`
