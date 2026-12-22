// EXPECT: error has an attribute, [[vertex_id]], that its type int is not valid for
// QUIRK (helper parameter attributes): [[vertex_id]] needs a uint or ushort scalar on a helper too, as Apple's
// compiler reports for an int.
#include <metal_stdlib>
using namespace metal;
float4 h(int i [[vertex_id]]) { return float4(float(i)); }
vertex float4 v() { return h(1); }
