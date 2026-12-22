// EXPECT: valid
// DISASM: OpFAdd
// DISASM: OpFNegate
// DISASM: OpAny
// DISASM: OpAll
// DISASM: OpINotEqual
//
// Apple: wherever a value of T is expected a pixel data type converts to T (arithmetic, unary, builtins,
// constructors, returns, arguments, ?:, ordering), and two of one kind compare to one bool.
#include <metal_stdlib>
using namespace metal;
half4 half_of(half4 v) { return v; }
rgba8unorm<half4> pixel_of(rgba8unorm<half4> v) { return v; }
half4 loaded(device rgba8unorm<half4> *q) { return q[0]; }
kernel void pixel_types_values(device rgba8unorm<half4> *p [[buffer(0)]], device rgba8snorm<half4> *s [[buffer(1)]],
    device float4 *o [[buffer(2)]], uint i [[thread_position_in_grid]]) {
    auto kept = p[i];
    auto doubled = p[i] * 2.0h;
    half4 h = p[i] + p[i + 1] - -p[i];
    h += p[i];
    h = half_of(p[i]) + loaded(p) + dot(p[i], p[i]) + half4(p[i]) + (o[i].x > 0 ? p[i] : half4(0));
    o[i] = float4(h + doubled);
    o[i + 1] = float4(p[i] < half4(1.0h)) + float4(half4(o[i]) != p[i]) + float4(half4(o[i]) == p[i]);
    o[i + 2] = float4(p[i] == p[i + 1], p[i] != kept, 0, 0);
    p[i] = pixel_of(half4(o[i]));
}
