// EXPECT: valid
// DISASM-NOT: OpFunctionCall
// Refs #470: two operator[] overloads returning references to different types, each used as a place; the type of the
// place is the chosen overload's.
#include <metal_stdlib>
using namespace metal;
struct M { float v[4]; float4 w[2]; thread float& operator[](int i) thread { return v[i]; } thread float4& operator[](uint2 i) thread { return w[i.x]; } };
kernel void struct_operator_subscript_overloads_of_different_types_as_places(device float* out [[buffer(0)]]) { M e = {{1,2,3,4}, {float4(1), float4(2)}}; thread float& f = e[1]; f += 5.0f; e[uint2(1, 0)].y++; out[0] = e.v[1] + e.w[1].y; }
