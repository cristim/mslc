// EXPECT: error the range of a range-based for has to be an array
//
// Apple accepts a braced list as the range, given <metal_stdlib> for its std::initializer_list. mslc reads the length of the range from the declaration of an array,
// and a list has none, so it is refused, not miscompiled.
#include <metal_stdlib>
using namespace metal;
kernel void range_for_braced_list_rejected(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    for (float a : { 1.0f, 2.0f }) { out[i] += a; }
}
