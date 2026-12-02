// EXPECT: valid
//
// Apple accepts the forward-declared struct as an incomplete type. mslc keeps the names incomplete:
// declaring them is accepted, using one as a type is rejected (typedef_of_incomplete_struct_use_rejected).
#include <metal_stdlib>
using namespace metal;
typedef struct Missing Alias;
kernel void typedef_of_undeclared_struct_forward(device uint* out [[buffer(0)]], uint i [[thread_position_in_grid]])
{ out[i] = i; }
