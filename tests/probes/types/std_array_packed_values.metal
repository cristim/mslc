// EXPECT: valid
// array<T, N> of packed vectors as a value: locals, braces, copies to and from a buffer, helpers by value and
// by thread reference, returns, elements and components and threadgroup memory.
#include <metal_stdlib>
using namespace metal;
struct S { array<packed_float3, 2> v; };
static array<packed_float3, 2> swapped(array<packed_float3, 2> a) {
    array<packed_float3, 2> r = { a[1], a[0] };
    return r;
}
static void bump(thread array<packed_float3, 2> &a) { a[0].x += 1.0; }
static float first(const thread array<packed_float3, 2> &a) { return a[0].x; }

kernel void std_array_packed_values(device S *p [[buffer(0)]], device float3 *o [[buffer(1)]],
    uint i [[thread_position_in_grid]])
{
    array<packed_float3, 2> a = p[i].v;
    array<packed_float3, 2> b = { float3(1.0), float3(2.0) };
    bump(a);
    b = swapped(a);
    a[1] = b[0] + b[1];
    b[1].yz = a[0].xy;
    float sum = first(a) + first(b) + first(swapped(p[i].v));
    threadgroup array<packed_float3, 2> g;
    g = b;
    S local = p[i];
    local.v = g;
    p[i] = local;
    p[i].v = a;
    o[i] = a[1] + float3(sum, float(sizeof(a)), float(a.size()));
}
