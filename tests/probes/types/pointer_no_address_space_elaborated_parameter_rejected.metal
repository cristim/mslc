// EXPECT: error pointer type must have explicit address space qualifier
//
// Apple refuses it with the same words.
#include <metal_stdlib>
using namespace metal;
struct F { float a; };
float h(struct F *p) { return p->a; }
kernel void pointer_no_address_space_elaborated_parameter_rejected(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    F f[1];
    f[0].a = 1.0f;
    out[i] = h(f);
}
