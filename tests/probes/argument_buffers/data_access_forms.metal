// EXPECT: valid
// What a member of an ordinary buffer struct supports: components, stores through device, references, helpers,
// a pointer to the buffer, enums and atomics.
// DISASM: OpAtomicIAdd
// DISASM: OpMatrixTimesVector
// REFLECT: { "name": "count", "kind": "Data",
#include <metal_stdlib>
using namespace metal;
enum Mode { Off, On };
struct R { texture2d<float> t; float4 color; float4x4 m; Mode mode; atomic_uint count; float values[4]; };
float red(float4 c) { return c.x; }
kernel void k(device R& r [[buffer(0)]], constant R* s [[buffer(1)]], device float4* o [[buffer(2)]],
    uint i [[thread_position_in_grid]])
{
    atomic_fetch_add_explicit(&r.count, 1u, memory_order_relaxed);
    device float4& c = r.color;
    c.x = red(s->color) + r.color.zw.y;
    r.color.yz = (*s).color.xy;
    r.values[i] = s[0].values[i] + r.t.read(uint2(i)).x;
    if (s->mode == On) { r.mode = Off; }
    o[i] = r.m * s->color;
}
