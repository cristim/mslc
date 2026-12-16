// EXPECT: error found identifier "b"
//
// The struct the alias names is never defined, so the alias is no type a variable can have. Apple: "variable has
// incomplete type 'B' (aka 'Never')". mslc does not take B as a type name there, which is where it stops.
#include <metal_stdlib>
using namespace metal;
using B = struct Never;
kernel void using_alias_of_struct_keyword_incomplete_rejected(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    B b;
    out[i] = 1.0f;
}
