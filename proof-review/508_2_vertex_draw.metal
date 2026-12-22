// EXPECT: vertex: all four ids ushort; every subtraction OpISub %int; DrawParameters and Int16 declared
#include <metal_stdlib>
using namespace metal;
struct V { float4 p [[position]]; };
vertex V vs(const ushort v [[vertex_id]], ushort i [[instance_id]], ushort bv [[base_vertex]], ushort bi [[base_instance]]) { V o; o.p = float4(v - 5, i - 5, bv - 5, bi - 5); return o; }
