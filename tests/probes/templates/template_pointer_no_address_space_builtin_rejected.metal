// EXPECT: error pointer type must have explicit address space qualifier
//
// A builtin type, also spelled metal::float4, in a template that is never instantiated. Apple refuses it where it
// is written, with the same words.
#include <metal_stdlib>
using namespace metal;
template <typename T> struct W { T a; metal::float4 *p; };
kernel void template_pointer_no_address_space_builtin_rejected(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    out[i] = 1.0f;
}
