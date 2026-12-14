// EXPECT: error pointer type must have explicit address space qualifier
//
// Apple refuses it with the same words.
#include <metal_stdlib>
using namespace metal;
struct F { float a; };
kernel void pointer_no_address_space_elaborated_local_rejected(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    F f;
    f.a = 1.0f;
    struct F *p = &f;
    out[i] = p->a;
}
