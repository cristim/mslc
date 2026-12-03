// EXPECT: error builtin "primitive_id" is not available in a vertex function
// Negative control: Apple reports "invalid 'primitive_id' attribute for input declaration in a vertex function".
#include <metal_stdlib>
using namespace metal;
vertex float4 v(uint p [[primitive_id]]) { return float4(float(p)); }
