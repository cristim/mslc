// EXPECT: error cannot bind to a vector element
// Refs #470: Apple: "non-const reference cannot bind to vector element". mslc accepted it before.
#include <metal_stdlib>
using namespace metal;
struct V { float4 v; thread float& operator[](int i) thread { return v[i]; } };
kernel void struct_operator_subscript_vector_element_reference_rejected(device float* out [[buffer(0)]]) { V a = {float4(1)}; out[0] = a[1]; }
