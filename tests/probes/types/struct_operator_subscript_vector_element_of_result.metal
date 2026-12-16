// EXPECT: valid
// DISASM-NOT: OpFunctionCall
// Refs #470: an element and a swizzle of the float4 a non-const operator[] refers to are stored into.
#include <metal_stdlib>
using namespace metal;
struct V { float4 v[2]; thread float4& operator[](int i) thread { return v[i]; } };
kernel void struct_operator_subscript_vector_element_of_result(device float* out [[buffer(0)]]) { V a = {{float4(1), float4(2)}}; a[1][3] = 5.0f; a[0].xy = float2(7, 8); out[0] = a.v[1].w + a.v[0].x; }
