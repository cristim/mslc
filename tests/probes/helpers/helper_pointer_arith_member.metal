// EXPECT: valid
// A member taken straight off a pointer arithmetic result, (p + i)->x, steps the pointer and reaches the field.
#include <metal_stdlib>
using namespace metal;
struct S { float x; };
float f(device S* p, uint i) { return (p + i)->x; }
kernel void helper_pointer_arith_member(device float* out [[buffer(0)]],
                                        device S* in [[buffer(1)]],
                                        uint i [[thread_position_in_grid]])
{ out[i] = f(in, i); }
