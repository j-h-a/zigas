pub inline fn _f32(v: anytype) f32 {
    return convert(f32, v);
}

pub inline fn _f64(v: anytype) f64 {
    return convert(f64, v);
}

pub inline fn _i8(v: anytype) i8 {
    return convert(i8, v);
}

pub inline fn _i16(v: anytype) i16 {
    return convert(i16, v);
}

pub inline fn _i32(v: anytype) i32 {
    return convert(i32, v);
}

pub inline fn _i64(v: anytype) i64 {
    return convert(i64, v);
}

pub inline fn _u8(v: anytype) u8 {
    return convert(u8, v);
}

pub inline fn _u16(v: anytype) u16 {
    return convert(u16, v);
}

pub inline fn _u32(v: anytype) u32 {
    return convert(u32, v);
}

pub inline fn _u64(v: anytype) u64 {
    return convert(u64, v);
}

pub inline fn _usize(v: anytype) usize {
    return convert(usize, v);
}

pub inline fn _isize(v: anytype) isize {
    return convert(isize, v);
}

pub inline fn _c_int(v: anytype) c_int {
    return convert(c_int, v);
}

pub inline fn _c_uint(v: anytype) c_uint {
    return convert(c_uint, v);
}

inline fn convert(comptime T: type, v: anytype) T {
    const V = @TypeOf(v);
    const dst = @typeInfo(T);
    const src = @typeInfo(V);

    if (V == T) return v;

    return switch (dst) {
        .float => switch (src) {
            .int, .comptime_int => @floatFromInt(v),
            .float, .comptime_float => @floatCast(v),
            else => @compileError("cannot convert " ++ @typeName(V) ++ " to " ++ @typeName(T)),
        },
        .int => switch (src) {
            .int, .comptime_int => @intCast(v),
            .float, .comptime_float => @intFromFloat(v),
            else => @compileError("cannot convert " ++ @typeName(V) ++ " to " ++ @typeName(T)),
        },
        else => @compileError("unsupported target type: " ++ @typeName(T)),
    };
}
