// EXPECT: error pointer type must have explicit address space qualifier
//
// Apple refuses it with the same words.
#include <metal_stdlib>
using namespace metal;
struct F { float a; };
struct G { struct F *p; };
kernel void pointer_no_address_space_struct_field_rejected(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    out[i] = 1.0f;
}
